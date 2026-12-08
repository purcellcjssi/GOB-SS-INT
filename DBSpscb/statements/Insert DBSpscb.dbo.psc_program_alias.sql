USE [DBSpscb];
GO

BEGIN

  DECLARE @v_path	varchar(255);

	IF (@@SERVERNAME = [DEVSERVER])
		SET @v_path ='C:\FTP_DATA\EXEDEV\Batch\';
	ELSE
		SET @v_path ='C:\FTP_DATA\EXEPRD\Batch\';


  DELETE FROM dbo.psc_program_alias
  WHERE (psc_program_alias IN ('AUDITBNK'
                              , 'AUDITRPT'
                              , 'DOWNLOAD'
                              , 'EVENT'
                              , 'EVENT2'
                              , 'INTEBANK'
                              , 'INTERFACE'
                              , 'REPORT'
                              , 'SAVEXTV'
                              , 'SENDAUDIT'
                              , 'SENDFILE'
                              , 'SSFORT'
                              , 'SSVENUS'
                              , 'UPDBANK'
                              , 'UPLOAD'
                              ,'RENAMEPAYSLIP'
                              ,'UPLOADPAYSLIP'
                              ));

  INSERT [dbo].[psc_program_alias] ([psc_key], [psc_pgm_name], [psc_window_id], [psc_pgm_op_sys], [psc_dbs_prog_sw], [psc_owner], [psc_access], [chgstamp])
  VALUES
    (N'AUDITBNK'	   , @v_path + N'AUDITBANK.BAT'		   , N'', N'', 0, N'DBS'	  , N'PUBLIC', 0)
  , (N'AUDITRPT'	   , @v_path + N'AUDITRPT.BAT'		   , N'', N'', 0, N'DBS'	  , N'PUBLIC', 0)
  , (N'DOWNLOAD'	   , @v_path + N'Interface.bat'	     , N'', N'', 0, N'DBS'	  , N'PUBLIC', 0)
  , (N'EVENT'	  	   , @v_path + N'EVENT.bat'				   , N'', N'', 0, N'JGROSS' , N'PUBLIC', 0)
  , (N'EVENT2'  	   , @v_path + N'EVENT2.bat'			   , N'', N'', 0, N'JGROSS' , N'PUBLIC', 0)
  , (N'INTEBANK'	   , @v_path + N'INTEBANK.BAT'		   , N'', N'', 0, N'DBS'		, N'PUBLIC', 0)
  , (N'INTERFACE'	   , @v_path + N'INTERFACE.BAT'		   , N'', N'', 0, N'DBS'		, N'PUBLIC', 0)
  , (N'REPORT'	     , @v_path + N'SendReport.bat'	   , N'', N'', 0, N'DBS'		, N'PUBLIC', 0)
  , (N'SAVEXTV'	     , @v_path + N'SAVE_EXTRACTV.bat'  , N'', N'', 0, N'DBS'		, N'PUBLIC', 0)
  , (N'SENDAUDIT'	   , @v_path + N'SendAudit.bat'		   , N'', N'', 0, N'DBS'		, N'PUBLIC', 0)
  , (N'SENDFILE'	   , @v_path + N'SENDFILE.bat'			 , N'', N'', 0, N'JGROSS' , N'PUBLIC', 0)
  , (N'UPDBANK' 	   , @v_path + N'UPDBANK.bat'			   , N'', N'', 0, N'DBS'		, N'PUBLIC', 0)
  , (N'UPLOAD'  	   , @v_path + N'UPLOAD_GOSL.bat'	   , N'', N'', 0, N'JGROSS' , N'PUBLIC', 0)
	, (N'RENAMEPAYSLIP', @v_path + 'PayslipDateStamp.bat', N'', N'', 0, N'DBS'    , N'PUBLIC', 0)
	, (N'UPLOADPAYSLIP', @v_path + 'UploadPayslip.bat'   , N'', N'', 0, N'DBS'    , N'PUBLIC', 0);

END
GO