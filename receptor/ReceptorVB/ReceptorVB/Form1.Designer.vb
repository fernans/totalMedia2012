<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()> _
Partial Class Form1
    Inherits System.Windows.Forms.Form

    'Form reemplaza a Dispose para limpiar la lista de componentes.
    <System.Diagnostics.DebuggerNonUserCode()> _
    Protected Overrides Sub Dispose(ByVal disposing As Boolean)
        Try
            If disposing AndAlso components IsNot Nothing Then
                components.Dispose()
            End If
        Finally
            MyBase.Dispose(disposing)
        End Try
    End Sub

    'Requerido por el Diseñador de Windows Forms
    Private components As System.ComponentModel.IContainer

    'NOTA: el Diseñador de Windows Forms necesita el siguiente procedimiento
    'Se puede modificar usando el Diseñador de Windows Forms.  
    'No lo modifique con el editor de código.
    <System.Diagnostics.DebuggerStepThrough()> _
    Private Sub InitializeComponent()
        Me.TestRight = New System.Windows.Forms.Button()
        Me.TestLeft = New System.Windows.Forms.Button()
        Me.TestRePag = New System.Windows.Forms.Button()
        Me.TestAvPag = New System.Windows.Forms.Button()
        Me.ShapeContainer1 = New Microsoft.VisualBasic.PowerPacks.ShapeContainer()
        Me.LineShape1 = New Microsoft.VisualBasic.PowerPacks.LineShape()
        Me.Info = New System.Windows.Forms.Label()
        Me.TestInicio = New System.Windows.Forms.Button()
        Me.TestFin = New System.Windows.Forms.Button()
        Me.Delay = New System.Windows.Forms.CheckBox()
        Me.SuspendLayout()
        '
        'TestRight
        '
        Me.TestRight.Location = New System.Drawing.Point(171, 10)
        Me.TestRight.Name = "TestRight"
        Me.TestRight.Size = New System.Drawing.Size(75, 23)
        Me.TestRight.TabIndex = 0
        Me.TestRight.Text = "Test Right"
        Me.TestRight.UseVisualStyleBackColor = True
        '
        'TestLeft
        '
        Me.TestLeft.Location = New System.Drawing.Point(9, 10)
        Me.TestLeft.Name = "TestLeft"
        Me.TestLeft.Size = New System.Drawing.Size(75, 23)
        Me.TestLeft.TabIndex = 1
        Me.TestLeft.Text = "Test Left"
        Me.TestLeft.UseVisualStyleBackColor = True
        '
        'TestRePag
        '
        Me.TestRePag.Location = New System.Drawing.Point(9, 32)
        Me.TestRePag.Name = "TestRePag"
        Me.TestRePag.Size = New System.Drawing.Size(75, 23)
        Me.TestRePag.TabIndex = 2
        Me.TestRePag.Text = "Test RePag"
        Me.TestRePag.UseVisualStyleBackColor = True
        '
        'TestAvPag
        '
        Me.TestAvPag.Location = New System.Drawing.Point(171, 32)
        Me.TestAvPag.Name = "TestAvPag"
        Me.TestAvPag.Size = New System.Drawing.Size(75, 23)
        Me.TestAvPag.TabIndex = 3
        Me.TestAvPag.Text = "Test AvPag"
        Me.TestAvPag.UseVisualStyleBackColor = True
        '
        'ShapeContainer1
        '
        Me.ShapeContainer1.Location = New System.Drawing.Point(0, 0)
        Me.ShapeContainer1.Margin = New System.Windows.Forms.Padding(0)
        Me.ShapeContainer1.Name = "ShapeContainer1"
        Me.ShapeContainer1.Shapes.AddRange(New Microsoft.VisualBasic.PowerPacks.Shape() {Me.LineShape1})
        Me.ShapeContainer1.Size = New System.Drawing.Size(254, 92)
        Me.ShapeContainer1.TabIndex = 4
        Me.ShapeContainer1.TabStop = False
        '
        'LineShape1
        '
        Me.LineShape1.Name = "LineShape1"
        Me.LineShape1.X1 = 4
        Me.LineShape1.X2 = 247
        Me.LineShape1.Y1 = 68
        Me.LineShape1.Y2 = 68
        '
        'Info
        '
        Me.Info.AutoSize = True
        Me.Info.Location = New System.Drawing.Point(6, 74)
        Me.Info.Name = "Info"
        Me.Info.Size = New System.Drawing.Size(75, 13)
        Me.Info.TabIndex = 5
        Me.Info.Text = "No conectado"
        '
        'TestInicio
        '
        Me.TestInicio.Location = New System.Drawing.Point(90, 2)
        Me.TestInicio.Name = "TestInicio"
        Me.TestInicio.Size = New System.Drawing.Size(75, 23)
        Me.TestInicio.TabIndex = 6
        Me.TestInicio.Text = "Test Inicio"
        Me.TestInicio.UseVisualStyleBackColor = True
        '
        'TestFin
        '
        Me.TestFin.Location = New System.Drawing.Point(90, 41)
        Me.TestFin.Name = "TestFin"
        Me.TestFin.Size = New System.Drawing.Size(75, 23)
        Me.TestFin.TabIndex = 7
        Me.TestFin.Text = "Test Fin"
        Me.TestFin.UseVisualStyleBackColor = True
        '
        'Delay
        '
        Me.Delay.AutoSize = True
        Me.Delay.Location = New System.Drawing.Point(181, 75)
        Me.Delay.Name = "Delay"
        Me.Delay.RightToLeft = System.Windows.Forms.RightToLeft.Yes
        Me.Delay.Size = New System.Drawing.Size(67, 17)
        Me.Delay.TabIndex = 8
        Me.Delay.Text = "Delay 2s"
        Me.Delay.UseVisualStyleBackColor = True
        '
        'Form1
        '
        Me.AutoScaleDimensions = New System.Drawing.SizeF(6.0!, 13.0!)
        Me.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font
        Me.ClientSize = New System.Drawing.Size(254, 92)
        Me.Controls.Add(Me.Delay)
        Me.Controls.Add(Me.TestFin)
        Me.Controls.Add(Me.TestInicio)
        Me.Controls.Add(Me.Info)
        Me.Controls.Add(Me.TestAvPag)
        Me.Controls.Add(Me.TestRePag)
        Me.Controls.Add(Me.TestLeft)
        Me.Controls.Add(Me.TestRight)
        Me.Controls.Add(Me.ShapeContainer1)
        Me.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle
        Me.MaximizeBox = False
        Me.MinimizeBox = False
        Me.Name = "Form1"
        Me.SizeGripStyle = System.Windows.Forms.SizeGripStyle.Hide
        Me.Text = "Receptor"
        Me.ResumeLayout(False)
        Me.PerformLayout()

    End Sub
    Friend WithEvents TestRight As System.Windows.Forms.Button
    Friend WithEvents TestLeft As System.Windows.Forms.Button
    Friend WithEvents TestRePag As System.Windows.Forms.Button
    Friend WithEvents TestAvPag As System.Windows.Forms.Button
    Friend WithEvents ShapeContainer1 As Microsoft.VisualBasic.PowerPacks.ShapeContainer
    Friend WithEvents LineShape1 As Microsoft.VisualBasic.PowerPacks.LineShape
    Public WithEvents Info As System.Windows.Forms.Label
    Friend WithEvents TestInicio As System.Windows.Forms.Button
    Friend WithEvents TestFin As System.Windows.Forms.Button
    Friend WithEvents Delay As System.Windows.Forms.CheckBox

End Class
