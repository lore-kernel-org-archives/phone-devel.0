Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508033;
	b=DoROGOLD+fW8n6XCl4HWeWExDsj0fTkUHxXY24wsHTuIDZnDY+BKvuPX1Qr/EkFNnWuP
	 5mKebhk8UVoc1+ASYzSc1tTGKcMd60N/ZohPq8jf0gURcivgu6iId7YHUOiVPB060R/Qo
	 dLk33wTVdTlx0AZcno+v6Bko7qcAUMwuLkIaItgV5EB/s98pvU7Rhkmv0lmerDjDVlpzH
	 SQXsXJugyWmfrSIffYGNiYA2IROE80FQusTbi1DXwbgyZIABqZaOB7MevytXBiOaN+Oau
	 5QjuoyRCrH5lbeia2K6ZelzcEx5mwOKUMYylSg+WCcjJXjKK4mWvTmTzNrjDrbzhAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2lektZOEBPD2bs2dkycxBANEzJYm3LfpGhB0sV67wcQ=;
	b=R5dPU0+vIuK/pWkOcOkzXp+Q0e/TXT5j3CxxLcXc5X5Y06o4J3BJHtX61EtGLtqCyYjg
	 /9PEakPh0nKsk2/qYOrbIp59ROoNfG7+Vnlptr93MeqNIcP6J2R9ZBN3/W8iIf9/azLsn
	 2Sz6uYPkEgVpOvwU+mVlsgQYQYWI8c9h+O6diljWz2dUlh3uXTk44/YqsnJCL81dyK4xD
	 DOYC1/XjLXC6yaFQQLrfdY22EcHZgNtRaYDnqZsEkHqBMTwSFvoDhf2o9x1vGsozGO+eN
	 wRmeRf/DH8UDPUNIbFfocnUoSaugep6ABe+g5XjGTTPvzj5fdvtn6zkbslXJB5zax8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1Gn4PVk;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392A1606A322
	for <phone-devel@vger.kernel.org>; Sat,  5 Dec 2026 22:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392A1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1Gn4PVk
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2609619a12.3
        for <phone-devel@vger.kernel.org>; Sat, 05 Dec 2026 14:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508030; x=1797112830; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2lektZOEBPD2bs2dkycxBANEzJYm3LfpGhB0sV67wcQ=;
        b=r1Gn4PVkCHmx0zLa70E7P8fGj6LsRPkYORqTEPR2J8bDO/bZH0y55sKWG98pNRuhPw
         quZUOhrYyq7Ir/izEwrpOrOt5DptbywRZ6H3xeMl1YX10b4bc3m124GObiGNiFAwezim
         IzS7K5DhbuwXI782fWRmOUvWzGkRulBPKWzatoLPykLEnf7xAhbfpxJWLJi84gjPC5SD
         DEwcetFOh8/qlQjMCa2MzaVpjiC3QDoX5IJGbU+oCK9knRjYZ1Lt3mC9UQGlc57GZDng
         w+52q06CjLQ8WeG81MQ67rlo5s5RQHOykcA5Lwg+O14F7BvnQ8Pps+mRKDrLYoswm5Jj
         pwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508030; x=1797112830;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2lektZOEBPD2bs2dkycxBANEzJYm3LfpGhB0sV67wcQ=;
        b=cWrLZW3s9GNs/WysXWWW46m2ra5/1exu5//+E7A7HOIzW6A5zs2x5wEmm3VoGFlyuf
         jH0ebXrHjfJHw5ucA1FLCNlRjVD+nB79K2tjpeDp7faXYOPKEcjrpiGxzc5/x2gX+b1E
         97IL8PQ2OC1WCVhZyVd6J6qZue3mUqjW9AcR+XNCjAdIv+NTSwkDWEq86B0qucifEyA1
         mK+LDfdMR3qfn/Um3usdop9loborDMyEUOW0QxDlFCmchgLpKrsR3hiOoxXMSg2VWaux
         6blKOdCZEL/1sKvqAJWh9brjbwAVAExx5pNOgq+3TnfpEHf9adgPgcjXFFa7nAVtdwsh
         Pvqw==
X-Forwarded-Encrypted: i=1; AL+hErHvODBCFtoAJb1/O0TYvsDp0I1Ag1msVMhcoqSOAAwUfCkDjZ46QHgHcjyJ8AFfd9r/6iLN7v3oxWGmJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJiiKMqXop4wPl7VcKEnBNNQReKOADG3b/I7Xn8vwykJIZzzVg
	IN3SXux0JfuVMITKHKVY5EM1BOXZ7R+n8k2xvr5ez3cn4ByEwqpXRV6+
X-Gm-Gg: AZFdTZcscKsAmA3xgmVcE5h9CKabnjwevlLWMIXhcsScsG1laCxNVt/g6gMNGaa7/RJ
	PBKhNBCHiVc5gRXpV5mJRgqa/ZGByKMV0SqPYQJL/bttdl4Jqz6DWdQp5QxMPacuZLz8XKUFB5o
	6d/CAS4vv//PHRtv9+wjanWbyDCiQlSEQilqZUgos/VgVdzC/SgO1s86iWhM8T70TZnV1FppHZF
	lbJYussAODclOZRUguPrcBmXWxp2HydYu86imZxIIHSJzMlAkifOwZUfx7AarD/En/VzkEYfDFl
	PyuKfFYtpPuHzidHqrSxOp12nq2ueWR7LNyb2PPXbIQz1yOEDUXEKOWPmHwWXB2W+vXB0s2nom+
	XTpAT+XH7UK01o8zKudS/vP5n48DVdCH9O1pLmzv3IZc/IyEfehURV2dtS50IxIEuaTrDknlWbK
	VDGD4V1kWuldsI8qYw27mG1eHS5SV6QDkdpIl7e0zsyASQeDNf/bVlz1Hgqh6P3AF1/dBmDMsU9
	4D4gFpx490CMJ0QTumv06l3XczrTxnJtqSGfQ1buxZ3+SC76o5GP4KwXTn5Mx1a+G868uweWKta
	pofUeD6ssuFJv8AnKvSLhpqtqEEpHoVbmxV7SxwjY8A=
X-Received: by 2002:a05:6402:2411:b0:6b5:9731:90fa with SMTP id 4fb4d7f45d1cf-6bcc04e400amr3434322a12.6.1796508030457;
        Sat, 05 Dec 2026 14:00:30 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm2173842a12.6.2026.12.05.14.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:00:30 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Sun, 06 Dec 2026 00:00:23 +0200
Subject: [PATCH] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtIgk3Rq4iLGH/rCEnKTFuE0
 rsbdfX4Nm8jhTCUzt1GgpWVa2lwh47SM5YRhu/N5K0PztveaB6cb4lZlzIaQa4zJqlJjYt2OIX
 UW4QjtcEkePD7N79c/9bl9kKav0fa9w+YGsA0fgAAAA==
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Enable ADSP, IPA, MPSS remoteproc nodes for Samsung Galaxy A52 and
A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
List firmware files needed for ADSP, MPSS, IPA firmwares, as well as
reserved memory in the common tree, and enable remoteprocs and Venus
video decoder in Samsung Galaxy A52 and A72.

These devices also include a compute DSP, however, it is not yet
supported in SC7180 (and therefore SM7125) upstream. Once support is
added, CDSP can be enabled.

Hexagonrpcd functionality requires "qcom,non-secure-domain" property
defined for ADSP fastrpc channel, it is currently missing in SC7180.
Other than that, all remoteprocs launch successfully.
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 22 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 22 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 ++++++++
 3 files changed, 52 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..bf25cc15c050 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/Samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/Samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/Samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/Samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..050a9b608e91 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/Samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/Samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/Samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/Samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..d432a49d44ea 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -379,6 +379,10 @@ &dispcc {
 	status = "disabled";
 };
 
+&ipa {
+	memory-region = <&ipa_fw_mem>;
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";
@@ -421,6 +425,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

