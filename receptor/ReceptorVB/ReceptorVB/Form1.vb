Imports System.Windows.Forms
Imports System.Runtime.InteropServices
Imports System.Net.Sockets
Imports System.Threading

Public Class Form1

    Private Declare Function keybd_event Lib "user32.dll" (ByVal bVk As Byte, bScan As Byte, dwFlags As IntPtr, dwExtraInfo As IntPtr) As IntPtr

    Private Sub SendKey(key As Byte)
        If (Me.Delay.Checked) Then
            System.Threading.Thread.Sleep(2000)
        End If
        keybd_event(0, key, 4, 0) 'UNICODE
        keybd_event(0, key, 4 + 2, 0) 'UNICODE+RELEASE
    End Sub

    Private Sub TestRight_Click(sender As Object, e As EventArgs) Handles TestRight.Click
        SendKey(205) '205 = RIGHT
    End Sub
    Private Sub TestLeft_Click(sender As Object, e As EventArgs) Handles TestLeft.Click
        SendKey(203) '203 = LEFT
    End Sub
    Private Sub TestAvPag_Click(sender As Object, e As EventArgs) Handles TestAvPag.Click
        SendKey(209) '209 = PAGEDOWN
    End Sub
    Private Sub TestRePag_Click(sender As Object, e As EventArgs) Handles TestRePag.Click
        SendKey(201) '201 = PAGEUP
    End Sub
    Private Sub TestInicio_Click(sender As Object, e As EventArgs) Handles TestInicio.Click
        SendKey(199) '199 = HOME
    End Sub
    Private Sub TestFin_Click(sender As Object, e As EventArgs) Handles TestFin.Click
        SendKey(207) '207 = END
    End Sub


    '----------------------- REFERENCIAS (METODOS DE ENVIAR MENSAJES de INPUT) ---------------------
    'Private Const VK_H As Short = 72
    'Private Const VK_E As Short = 69
    'Private Const VK_L As Short = 76
    'Private Const VK_O As Short = 79

    Private Const KEYEVENTF_KEYUP As Integer = &H2
    Private Const KEYEVENTF_UNICODE As Integer = &H4
    Private Const KEYEVENTF_SCANCODE As Integer = &H8
    Private Const INPUT_MOUSE As Integer = 0
    Private Const INPUT_KEYBOARD As Integer = 1
    Private Const INPUT_HARDWARE As Integer = 2

    'Private Structure MOUSEINPUT
    ' Public dx As Integer
    ' Public dy As Integer
    ' Public mouseData As Integer
    ' Public dwFlags As Integer
    ' Public time As Integer
    ' Public dwExtraInfo As IntPtr
    ' End Structure

    'Private Structure KEYBDINPUT
    '    Public wVk As Short
    '    Public wScan As Short
    '    Public dwFlags As Integer
    '    Public time As Integer
    '    Public dwExtraInfo As IntPtr
    'End Structure

    'Private Structure HARDWAREINPUT
    '    Public uMsg As Integer
    '    Public wParamL As Short
    '    Public wParamH As Short
    'End Structure

    '<StructLayout(LayoutKind.Explicit)> _
    'Private Structure INPUT
    '    <FieldOffset(0)> _
    '    Public type As Integer
    '    <FieldOffset(4)> _
    '    Public mi As MOUSEINPUT
    '    <FieldOffset(4)> _
    '    Public ki As KEYBDINPUT
    '    <FieldOffset(4)> _
    '    Public hi As HARDWAREINPUT
    'End Structure

    'Private Declare Function GetForegroundWindow Lib "user32.dll" () As IntPtr
    'Private Declare Function SendMessage Lib "user32.dll" Alias "SendMessageA" (ByVal hWnd As IntPtr, ByVal wMsg As Integer, ByVal wParam As Integer, ByVal lParam As IntPtr) As IntPtr
    'Private Declare Function PostMessage Lib "user32.dll" Alias "PostMessageA" (ByVal hwnd As IntPtr, ByVal wMsg As Integer, ByVal wParam As Integer, ByVal lParam As IntPtr) As IntPtr
    'Private Declare Function keybd_event Lib "user32.dll" (ByVal bVk As Byte, bScan As Byte, dwFlags As IntPtr, dwExtraInfo As IntPtr) As IntPtr
    'Private Declare Function SendInput Lib "user32.dll" (ByVal nInputs As Integer, ByVal pInputs() As INPUT, ByVal cbSize As Integer) As Integer

    '   Private Sub SendKey(ByVal bKey As Short, unicode As Boolean=true)
    '        Dim GInput(1) As INPUT
    '        Dim bScan As Short = 0
    '        If (unicode) Then
    '            bScan = bKey
    '            bKey = 0
    '        End If
    '
    '        ' press the key
    '        GInput(0).type = INPUT_KEYBOARD
    '        GInput(0).ki.wVk = bKey
    '        GInput(0).ki.wScan = bScan
    '        If (unicode) Then
    '            GInput(0).ki.dwFlags = KEYEVENTF_UNICODE 'KEYEVENTF_SCANCODE
    '        Else
    '            GInput(0).ki.dwFlags = 0
    '        End If
    '
    '        ' release the key
    '        GInput(1).type = INPUT_KEYBOARD
    '        GInput(1).ki.wVk = bKey
    '        GInput(1).ki.wScan = bScan
    '        If (unicode) Then
    '            GInput(1).ki.dwFlags = KEYEVENTF_KEYUP Or KEYEVENTF_UNICODE 'KEYEVENTF_SCANCODE
    '        Else
    '            GInput(1).ki.dwFlags = 0
    '        End If
    '
    '    SendInput(2, GInput, Marshal.SizeOf(GetType(INPUT)))
    'End Sub

    Private tcpLsn As TcpListener
    Private tcpThd As Thread
    Private Socket As Socket 'Socket utilizado para mantener la conexion con el cliente

    Private Sub Form1_Load(sender As Object, e As EventArgs) Handles MyBase.Load
        'Iniciar escucha al puerto 1234
        tcpLsn = New TcpListener(1234)
        'Inicio la escucha
        tcpLsn.Start()

        'Creo un thread para que se quede escuchando la llegada de un cliente
        tcpThd = New Thread(AddressOf Me.EsperarCliente)
        tcpThd.IsBackground = True
        tcpThd.Start()
    End Sub

    Private Sub SetText(ByVal [text] As String)
        ' InvokeRequired required compares the thread ID of the 
        ' calling thread to the thread ID of the creating thread. 
        ' If these threads are different, it returns true. 
        If Me.Info.InvokeRequired Then
            Dim d As New ContextCallback(AddressOf SetText)
            Me.Invoke(d, New Object() {[text]})
        Else
            Me.Info.Text = [text]
        End If
    End Sub

    Private Sub EsperarCliente()
        While True
            SetText("No conectado")
            'Guardo el Socket que utilizo para mantener la conexion con el cliente
            Socket = tcpLsn.AcceptSocket() 'Se queda esperando la conexion de un cliente
            SetText("Conected with... " + CType(Socket.RemoteEndPoint, System.Net.IPEndPoint).Address.ToString)


            ' atender al cliente
            Dim Recibir() As Byte 'Array utilizado para recibir los datos que llegan
            Dim Ret As Integer = 0
            While True
                If Socket.Connected Then
                    Recibir = New Byte(100) {}
                    Try
                        'Me quedo esperando a que llegue un mensaje desde el cliente
                        Ret = Socket.Receive(Recibir, Recibir.Length, SocketFlags.None)
                        If Ret > 0 Then
                            'mensaje recibido
                            SetText("Last Received " + FormatNumber(Recibir(0)))
                            'Genero el evento de la recepcion del mensaje
                            SendKey(Recibir(0))
                        Else
                            'fin de la conexion
                            Exit While
                        End If
                    Catch e As Exception
                        If Not Socket.Connected Then
                            'fin de la conexion
                            Exit While
                        End If
                    End Try
                End If
            End While

            Socket.Disconnect(True)
            ' volver a esperar nueva conexion
        End While
    End Sub

End Class
