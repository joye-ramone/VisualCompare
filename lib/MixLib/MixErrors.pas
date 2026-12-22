{$I Defines.inc}

{$ifndef bTrace} {$undef bTraceError} {$endif}

unit MixErrors;

interface

uses
  Windows,
  MixTypes,
  MixUtils;


{******************************************************************************}
{******************************} implementation {******************************}
{******************************************************************************}

uses
  MixConsts,
  MixDebug;


{$I FPC\MixErrors.inc}



initialization
  InitExceptions;
finalization
  DoneExceptions;
end.

