function qdd = manipulator_dynamics(theta, thetad, tau)
    % 입력 변수
    th1 = theta(1);   % 첫 번째 관절 각도
    th2 = theta(2);   % 두 번째 관절 각도
    dth1 = thetad(1); % 첫 번째 관절 각속도
    dth2 = thetad(2); % 두 번째 관절 각속도
    tau1 = tau(1);    % 첫 번째 관절 토크
    tau2 = tau(2);    % 두 번째 관절 토크

    % 로봇 파라미터
    m1 = 1; m2 = 1; L1 = 1; L2 = 1; G_const = 9.8;

    % 질량 행렬
    M11 = (m1 + m2) * (L1^2) + m2 * (L2^2) + 2 * m2 * L1 * L2 * cos(th2);
    M12 = m2 * (L2^2) + m2 * L1 * L2 * cos(th2);
    M21 = M12;
    M22 = m2 * (L2^2);
    M = [M11 M12; M21 M22];

    % 코리올리스 행렬
    C11 = -m2 * L1 * L2 * (2 * dth1 * dth2 + dth2^2) * sin(th2);
    C21 = -m2 * L1 * L2 * (dth1^2 + dth1 * dth2) * sin(th2);
   
    C = [C11;C21];

    % 중력 벡터
    G11 = -(m1 + m2) * G_const * L1 * sin(th1) - m2 * G_const * L2 * sin(th1 + th2);
    G21 = -m2 * G_const * L2 * sin(th1 + th2);
    G = [G11; G21];

    % 외부 힘 벡터
    Tau = [tau1; tau2];

    % 각 관절에 필요한 토크 계산
    qdd = M \ (Tau - C * [dth1; dth2] - G);
end
