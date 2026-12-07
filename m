Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660661;
	b=wASctibMK4z2VMf3iFsQOCnMFSQBthvGlSMCZYpHpbg4JPPgmYYwhXfhDSwVpbJNCgp5
	 fPyQRBSnD4ONcWzHd2+mzduQI2HHR8jjELZJD5ZsbSnB5ld7s+VVx796x8uDj9MohsHRW
	 qQTXOXXFdpTxuqhZgt5ksOaS68LYOHmvgwtaXLY7ytDX+aLWzZNrvfdqZZKPsAUzST8Jz
	 6k5Je55nqlpfSGy9hVZcZ9+W270ihVomixT0WP9E6YV/5OXdjg/MAR8a3p6xYC7YyYjhv
	 2VQAU4exDP21QWCEAXqjDvmKx2e0YpHo1skWozGwaUC6UGX/Uk3eTRnZvrh/L+0HbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=YIyikMJtWIbv1uDdm6sem+VTJEXyoRxxPUznRKBJBBU=;
	b=yY8cNJzXQ1NpSZzT9VcNymn1xApyqoYeiDIHQ82if6VbEs9gc6JW0ca408Mw6OBEJKdF
	 MCm8Jna+0zQHEAFag7CfBmCvZvx9+r2ptiQiWfCEhHtNw1F5OuDxcDnsaWMVbf0F6BY2U
	 0Qw0Je182lOBgUZH1TScaUUTiBcLg3zySQAoPL4udR8H9HP6D/LiAfLgb9ExszReSLQv/
	 Ys0HQ0LOggPOuk9lG4kwKLABn+CeeoeozRcrE6OQJLiBDZIbKTzTcYuopNWmrdfb/4iaM
	 wOUKPqDu0wFYaeVgyEF0rBt+JYzPupPNVmmXUMzNIm3iODyO08KFNIntYOYaLIlpR3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlB46VU3;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A4E606A322
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 16:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A4E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlB46VU3
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a192844so478311666b.1
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 08:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660659; x=1797265459; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YIyikMJtWIbv1uDdm6sem+VTJEXyoRxxPUznRKBJBBU=;
        b=KlB46VU3itZ4Hr+aj2inlT0I40mOgZczPMm4c0noFj5Tfmmb7XzEjL3GTajxb76CRn
         SPtd1NsMMhXM/mTi4x6weyl0i0SIDjivbTxNcb4gmDJNRqh0Y84WBGSEaI+sPnBbyk1L
         soui+8axlKna4RwWB4EcITS5lQnDsD85n4COIOEhZC/KHHXcXKYginxHKR0jhM51P4nb
         zyg2+db1cHuvVVf2SaT0ri/hBNVIXCFJNcWdiWYtjcidl8qZsN61molBECNAkRv3G2/U
         /cLC7Xu7Vz/gHCa7pkzN0YepFX0X3SSFDIhYtgIGva8UkacGV2k+HTA5sMO8g2hHXyJu
         uGbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660659; x=1797265459;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YIyikMJtWIbv1uDdm6sem+VTJEXyoRxxPUznRKBJBBU=;
        b=Ftt/sR6mHEqfeuOPZHBPwgSbCZpJnfNA8H4VHGu7q7ArnYT3w+r2xKVc1Wo4DR2aWe
         Xk9Vf4U3D2HE+sVcyWDA1YAPCtT58E8EPuyOmlPK35f4o6kbc360fCkg1bow8rAsu943
         r/DaZHshcXcJ1/4MEP94RjWQw4cP9kuTD4dQZvug2pc+ldMAd0IQW8NCJKcPfZ8lXlZs
         mQKS5P5yx5hVewjGANtXzmCUGIamnS/UboHg31PufkXkHx+8UBMxrknpSQW3I+l1/CH4
         i7NYOrsDygWIdzCyaXbjoekBd/4p93d1nUV7BOVJUF65pbLfvtB3DwSDp4dUCeidYT5j
         CvGg==
X-Forwarded-Encrypted: i=1; AL+hErF9HLr5lSmqcxjJKjewomaUUKpzDsTmGUsP+x4TuGxBR2hsJq3Y4JmjQzn3ob7MJvEdilWNBmQi2/ZlzA==@vger.kernel.org
X-Gm-Message-State: APuU4Z882SEKWXYnUvCYi9J3/DJEGLT2YYf8cC70Kgsox0fUe5zqLYAO
	UJNm8Ro+mArOU00eCq4PIWbqgEXNFd3rlB10TUctZiJxSn1YXyeLNfRa
X-Gm-Gg: AZFdTZfOTV3NxpEEvoLFYbsHeAqJv0maIIoVgNgNrEY54fkkDkEfvd/OCI2cMD+o+iP
	rZ3p+m7DuA0nSJZUOmVsCIGIq1zKvB6ux3hLmn6lS5KqClq3cYlKeZYdxRGYoCKlOhvLotCO7zm
	2w5cE6b4b3JMvzGFOTRlXsYSCFbffI/SKs6Ls84IJ6Jz48Cm+Sy3m/Go/cNKn9h4bWW5wxQy280
	UCEEUqbeATbiiImFfmJkmoSmLEf9P58xrJ8ZG08+s/2cMrMZtfPl2W52gz967CzX6+spTkMM5nK
	wnEwBQKXNQujSnLe/6TIBFZ/nqzGwE0vqAhsTZk5+1Pr4yPCu1tYXhruLCW4wvrF2/rF0YxphEQ
	4cPPPUV35+O01zMz6dmPydz84BFUTNIxOEhpzRZpkkEbICMthv39mpWIs6NTi4VxDzyzAU+DK1V
	V0QzQZz1KBvJ2qIEMPX1z5JjfcaNBxRbFg1gu3oblipJUepn4gDVdg0qSuvn5MVzAIuPCdLDWw9
	gazXu/UJUsrZM+8yZ0UxXtHkEWdevkZfVNhh3pfI80JvBNqqtBrwY/mwx5eDHTckoJ/LdB80Ac5
	al2rmm3kzLvnkd/ylzSrOzAY0HIc
X-Received: by 2002:a17:907:3c8d:b0:c55:73fa:c750 with SMTP id a640c23a62f3a-c5573fac7f2mr15327066b.8.1796660658539;
        Mon, 07 Dec 2026 08:24:18 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm433255866b.50.2026.12.07.08.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:24:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Mon, 07 Dec 2026 18:24:17 +0200
Subject: [PATCH v2] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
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
Message-Id: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBAFf4Xs2Zq2QEFP/ofhUMsKNbYlXSAaw
 r9bMF49vUzyMrMAYbRIcM4WiDhbssEnkIcMTK99h8y2iUFyqYTkJSNXCZlGO5p8xyK6MOIQgyE
 mNK9OypQcVQFJMES829cuvzZfpun2QDNuxu3RWxpDfO/1WWy/X0j9C82CCcbzusayqHM07aVz2
 j6PJjho1nX9AEF6sBjWAAAA
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Enable ADSP, IPA, MPSS remoteproc and Venus video codec nodes for
Samsung Galaxy A52 and A72, and list firmwares needed for them.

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
Changes in v2:
- Mentioned enabling Venus in the commit message (sashiko)
- Added "qcom,gsi-loader" to IPA node (sashiko)
- Converted the vendor name in firmware paths to lowercase
- Link to v1: https://patch.msgid.link/20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 22 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 22 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 10 ++++++++++
 3 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..48c3065a6b1e 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..3e23f8005aab 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,28 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..7daaf9903695 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -379,6 +379,12 @@ &dispcc {
 	status = "disabled";
 };
 
+&ipa {
+	memory-region = <&ipa_fw_mem>;
+
+	qcom,gsi-loader = "self";
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";
@@ -421,6 +427,10 @@ &qfprom {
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

