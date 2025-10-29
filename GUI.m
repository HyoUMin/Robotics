function varargout = GUI(varargin)
% GUI MATLAB code for GUI.fig
%      GUI, by itself, creates a new GUI or raises the existing
%      singleton*.
%
%      H = GUI returns the handle to a new GUI or the handle to
%      the existing singleton*.
%
%      GUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI.M with the given input arguments.
%
%      GUI('Property','Value',...) creates a new GUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before GUI_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to GUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help GUI

% Last Modified by GUIDE v2.5 07-Jun-2024 15:02:08

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @GUI_OpeningFcn, ...
                   'gui_OutputFcn',  @GUI_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT

% --- Executes just before GUI is made visible.
function GUI_OpeningFcn(hObject, eventdata, handles, varargin)
% 초기화 코드: 슬라이더와 텍스트 필드를 초기화합니다.
handles.output = hObject;


    % Update handles structure
    guidata(hObject, handles);
    % 슬라이더 초기화 (각 슬라이더의 최소값, 최대값, 초기값 설정)
    set(handles.th1_, 'Min', 0, 'Max', 360, 'Value', 0);
    set(handles.th2_, 'Min', 0, 'Max', 360, 'Value', 0);
    set(handles.th3_, 'Min', 0, 'Max', 360, 'Value', 0);
    set(handles.th4_, 'Min', 0, 'Max', 360, 'Value', 0);
    set(handles.th5_, 'Min', 0, 'Max', 360, 'Value', 0);
    set(handles.th6_, 'Min', 0, 'Max', 360, 'Value', 0);

    % 텍스트 필드 초기화
    set(handles.theta1, 'String', '0');
    set(handles.theta2, 'String', '0');
    set(handles.theta3, 'String', '0');
    set(handles.theta4, 'String', '0');
    set(handles.theta5, 'String', '0');
    set(handles.theta6, 'String', '0');

% --- Outputs from this function are returned to the command line.
function varargout = GUI_OutputFcn(hObject, eventdata, handles) 
% varargout를 수정하여 필요하지 않은 출력 제거
varargout{1} = handles.output;

% --- 슬라이더 값 변경시 호출되는 콜백 함수
function th1__Callback(hObject, eventdata, handles)
th1_value = get(hObject, 'Value');
set(handles.theta1, 'String', num2str(th1_value));

function th2__Callback(hObject, eventdata, handles)
th2_value = get(hObject, 'Value');
set(handles.theta2, 'String', num2str(th2_value));

function th3__Callback(hObject, eventdata, handles)
th3_value = get(hObject, 'Value');
set(handles.theta3, 'String', num2str(th3_value));

function th4__Callback(hObject, eventdata, handles)
th4_value = get(hObject, 'Value');
set(handles.theta4, 'String', num2str(th4_value));

function th5__Callback(hObject, eventdata, handles)
th5_value = get(hObject, 'Value');
set(handles.theta5, 'String', num2str(th5_value));

function th6__Callback(hObject, eventdata, handles)
th6_value = get(hObject, 'Value');
set(handles.theta6, 'String', num2str(th6_value));

% --- 텍스트 필드 값 변경시 호출되는 콜백 함수
function theta1_Callback(hObject, eventdata, handles)
theta1_value = str2double(get(hObject, 'String'));
set(handles.th1_, 'Value', theta1_value);

function theta2_Callback(hObject, eventdata, handles)
theta2_value = str2double(get(hObject, 'String'));
set(handles.th2_, 'Value', theta2_value);

function theta3_Callback(hObject, eventdata, handles)
theta3_value = str2double(get(hObject, 'String'));
set(handles.th3_, 'Value', theta3_value);

function theta4_Callback(hObject, eventdata, handles)
theta4_value = str2double(get(hObject, 'String'));
set(handles.th4_, 'Value', theta4_value);

function theta5_Callback(hObject, eventdata, handles)
theta5_value = str2double(get(hObject, 'String'));
set(handles.th5_, 'Value', theta5_value);

function theta6_Callback(hObject, eventdata, handles)
theta6_value = str2double(get(hObject, 'String'));
set(handles.th6_, 'Value', theta6_value);

% --- 슬라이더 생성시 초기 설정
function th1__CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end

function th2__CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end

function th3__CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end

function th4__CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end

function th5__CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end

function th6__CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end

% --- 텍스트 필드 생성시 초기 설정
function theta1_CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function theta2_CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function theta3_CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function theta4_CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function theta5_CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function theta6_CreateFcn(hObject, eventdata, handles)
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
    % 텍스트 필드의 값을 가져와서 라디안 단위로 변환
    th1 = str2double(get(handles.theta1, 'String')) * pi / 180;
    th2 = str2double(get(handles.theta2, 'String')) * pi / 180;
    th3 = str2double(get(handles.theta3, 'String')) * pi / 180;
    th4 = str2double(get(handles.theta4, 'String')) * pi / 180;
    th5 = str2double(get(handles.theta5, 'String')) * pi / 180;
    th6 = str2double(get(handles.theta6, 'String')) * pi / 180;

    % 각도 배열 생성
    theta = [th1, th2, th3, th4, th5, th6];
    dir = get(handles.dir, 'String');
    dis = str2double(get(handles.distance, 'String'));
    int = str2double(get(handles.interval, 'String'));

    % DH 파라미터 기반으로 로봇 매니퓰레이터 시각화 및 엔드 이펙터 위치 반환
   [T, J] = DH_Parameter(theta, dir, dis, int);
    set(handles.xPosition, 'String', num2str(T.t(1)));
    set(handles.yPosition, 'String', num2str(T.t(2)));
    set(handles.zPosition, 'String', num2str(T.t(3)));
    

    
% --- Executes on button press in Reset.
function Reset_Callback(hObject, eventdata, handles)
    % 각도를 0으로 초기화
    th1 = 0; th2 = 0; th3 = 0;
    th4 = 0; th5 = 0; th6 = 0;

    % 각도 배열 생성
    theta = [th1, th2, th3, th4, th5, th6];

    % 텍스트 필드와 슬라이더 초기화
    set(handles.theta1, 'String', '0');
    set(handles.theta2, 'String', '0');
    set(handles.theta3, 'String', '0');
    set(handles.theta4, 'String', '0');
    set(handles.theta5, 'String', '0');
    set(handles.theta6, 'String', '0');

    set(handles.th1_, 'Value', 0);
    set(handles.th2_, 'Value', 0);
    set(handles.th3_, 'Value', 0);
    set(handles.th4_, 'Value', 0);
    set(handles.th5_, 'Value', 0);
    set(handles.th6_, 'Value', 0);

    % dir, dis, int 초기화
    dir = '0'; dis = 0; int = 0;

    % UI 요소도 초기화
    set(handles.dir, 'String', dir);
    set(handles.distance, 'String', '0'); % distance 문자열로 설정
    set(handles.interval, 'String', '0'); % interval 문자열로 설정
   
    % DH 파라미터 기반으로 로봇 매니퓰레이터 시각화 및 엔드 이펙터 위치 반환
    [T, J] = DH_Parameter(theta, dir, dis, int);

    set(handles.xPosition, 'String', num2str(T.t(1)));
    set(handles.yPosition, 'String', num2str(T.t(2)));
    set(handles.zPosition, 'String', num2str(T.t(3)));


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% 슬라이더 값을 가져와서 라디안 단위로 변환
    th1 = get(handles.th1_, 'Value') * pi / 180;
    th2 = get(handles.th2_, 'Value') * pi / 180;
    th3 = get(handles.th3_, 'Value') * pi / 180;
    th4 = get(handles.th4_, 'Value') * pi / 180;
    th5 = get(handles.th5_, 'Value') * pi / 180;
    th6 = get(handles.th6_, 'Value') * pi / 180;

    % 각도 배열 생성
    theta = [th1, th2, th3, th4, th5, th6];

    % 텍스트 필드 업데이트
    set(handles.theta1, 'String', num2str(th1 * 180 / pi));
    set(handles.theta2, 'String', num2str(th2 * 180 / pi));
    set(handles.theta3, 'String', num2str(th3 * 180 / pi));
    set(handles.theta4, 'String', num2str(th4 * 180 / pi));
    set(handles.theta5, 'String', num2str(th5 * 180 / pi));
    set(handles.theta6, 'String', num2str(th6 * 180 / pi));
    dir = get(handles.dir, 'String');
    dis = str2double(get(handles.distance, 'String'));
    int = str2double(get(handles.interval, 'String'));

    % DH 파라미터 기반으로 로봇 매니퓰레이터 시각화
    [T, J] = DH_Parameter(theta, dir, dis, int);
    set(handles.xPosition, 'String', num2str(T.t(1)));
    set(handles.yPosition, 'String', num2str(T.t(2)));
    set(handles.zPosition, 'String', num2str(T.t(3)));

function xPosition_Callback(hObject, eventdata, handles)
% hObject    handle to xPosition (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of xPosition as text
%        str2double(get(hObject,'String')) returns contents of xPosition as a double

% --- Executes during object creation, after setting all properties.
function xPosition_CreateFcn(hObject, eventdata, handles)
% hObject    handle to xPosition (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function yPosition_Callback(hObject, eventdata, handles)
% hObject    handle to yPosition (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of yPosition as text
%        str2double(get(hObject,'String')) returns contents of yPosition as a double

% --- Executes during object creation, after setting all properties.
function yPosition_CreateFcn(hObject, eventdata, handles)
% hObject    handle to yPosition (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function zPosition_Callback(hObject, eventdata, handles)
% hObject    handle to zPosition (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of zPosition as text
%        str2double(get(hObject,'String')) returns contents of zPosition as a double

% --- Executes during object creation, after setting all properties.
function zPosition_CreateFcn(hObject, eventdata, handles)
% hObject    handle to zPosition (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function dir_Callback(hObject, eventdata, handles)
% hObject    handle to dir (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dir as text
%        str2double(get(hObject,'String')) returns contents of dir as a double

% --- Executes during object creation, after setting all properties.
function dir_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dir (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function distance_Callback(hObject, eventdata, handles)
% hObject    handle to distance (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of distance as text
%        str2double(get(hObject,'String')) returns contents of distance as a double

% --- Executes during object creation, after setting all properties.
function distance_CreateFcn(hObject, eventdata, handles)
% hObject    handle to distance (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function interval_Callback(hObject, eventdata, handles)
% hObject    handle to interval (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of interval as text
%        str2double(get(hObject,'String')) returns contents of interval as a double
 

% --- Executes during object creation, after setting all properties.
function interval_CreateFcn(hObject, eventdata, handles)
% hObject    handle to interval (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function theta1__Callback(hObject, eventdata, handles)
% hObject    handle to theta1_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of theta1_ as text
%        str2double(get(hObject,'String')) returns contents of theta1_ as a double


% --- Executes during object creation, after setting all properties.
function theta1__CreateFcn(hObject, eventdata, handles)
% hObject    handle to theta1_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function theta4__Callback(hObject, eventdata, handles)
% hObject    handle to theta4_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of theta4_ as text
%        str2double(get(hObject,'String')) returns contents of theta4_ as a double


% --- Executes during object creation, after setting all properties.
function theta4__CreateFcn(hObject, eventdata, handles)
% hObject    handle to theta4_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function theta2__Callback(hObject, eventdata, handles)
% hObject    handle to theta2_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of theta2_ as text
%        str2double(get(hObject,'String')) returns contents of theta2_ as a double


% --- Executes during object creation, after setting all properties.
function theta2__CreateFcn(hObject, eventdata, handles)
% hObject    handle to theta2_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function theta5__Callback(hObject, eventdata, handles)
% hObject    handle to theta5_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of theta5_ as text
%        str2double(get(hObject,'String')) returns contents of theta5_ as a double


% --- Executes during object creation, after setting all properties.
function theta5__CreateFcn(hObject, eventdata, handles)
% hObject    handle to theta5_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function theta3__Callback(hObject, eventdata, handles)
% hObject    handle to theta3_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of theta3_ as text
%        str2double(get(hObject,'String')) returns contents of theta3_ as a double


% --- Executes during object creation, after setting all properties.
function theta3__CreateFcn(hObject, eventdata, handles)
% hObject    handle to theta3_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function theta6__Callback(hObject, eventdata, handles)
% hObject    handle to theta6_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of theta6_ as text
%        str2double(get(hObject,'String')) returns contents of theta6_ as a double


% --- Executes during object creation, after setting all properties.
function theta6__CreateFcn(hObject, eventdata, handles)
% hObject    handle to theta6_ (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

