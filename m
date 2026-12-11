Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007704;
	b=AgqCsz+oQMOXB4B/NuDkqf96Fb8W5i2CY0I3rw4HBtToOaHFgt/uQQBYzjBFb0buo5fy
	 Xs2I2Ro4gYUtwSSkdbBfMg3zS+Je8sT5VVWsKWD12McsoyUD2nDYO+wrdH0A6YcBjA93o
	 v/ry5x1Wx6ujOcIHrIk8n08BqGTgf3wfhQcVtscrALEZXqapemEXMhR4AT7j1aO8DMFZF
	 Qz90B9mPLMxl/HdxKJ915b4uXcxwp8Rjmw8DQ8qTVsbi+7A0n2RsuL6aja8bA6vVohww5
	 GzIg/rmC42xwHb3DWWtj3v4ORyvWmuR+zRMMz5HEnxFVFKtfo7t8boKJ4jAfNXrb3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
	b=2PVYY1Y20I6x1+o8PddBBpmrFPAF9EVBGd/jeLaPEWiRkL63rqOItVJ/mgZpgyB9yOHM
	 cIvyTMjYZTyhQWnwRD47OBBGEj9zLLb7OH5NCFJG+hfuBdE0e5mnQDAcF3/MxJ1ThuIc9
	 lqN8H3tW6itPj7s2ZTpnV9vrJUNbmAt7rWN7F/viJ0T1zmwK9HSEVr+h0JbJDGQRdRpEZ
	 HrVMDnlZE1lH4SL7pCh0L1C0SgVHUGStcKAeyp8BskDJlQXZeeERgjQw5wCBMEWV0qnK5
	 iKDva/+dp9iQ9HQKHXXDZ0cAg4Hb3Yba4OnMsMscsMCWWB76QMDoeNBSTEu4BZUtdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BCC606A330
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BCC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso1231878a12.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007702; x=1797612502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=BrMooqCbR7hB1k6fH/m0vX2vxG1Pkt30NUzxUNgpmZJHoz5zISoSfkRFI5xW2J7Sre
         9phBEEsQ6eYGUoUrZ90OFVl9DUDzMpsN33p7109Ak0Usmjr5YbsEL386HT2SKOnFILrf
         XjT+VCxEXK1QMLIW+87zxfP8+T+OXa14tOtV1vTG3kvTIVSxeSX8gH0RwWzeYAZk8CO3
         nSnvuqIq5E2EnrkJt/Spe5AmIkJlgNa9UxRn3scJTRJk0A8Twsm4L08596ilOcJz+PWj
         ZWQj+UcPla5kL3oiHH9DznhuUc1r0Py0KcDpaWpaAf6awu9AEchKU5Hptk4/kvcTcwkT
         CAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007702; x=1797612502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=umtqVh06sgQ4HwytPLD+m//R+gxtBSTumlal2zjAnUjlDS+5oT0V0f8nbalpZ6yPAO
         1LpogS4LL7JdibUw+aBU0qL0/cYa6rrZ8CrwkI67rLZHm/oFbd8iybJKcYYRFSOS6qDA
         WvXRi+Qn7EM1V+E1cG9YL7K+zcC4WdAWLharE90Yixl5IINvo/qWEi8MYMTcTNqJmbQ0
         U/ff9ZjvfJ19Zco0Yg8M/DClEbAHTr7OAvuVfp4KA0dzWjonjpjroS5wPIwB8jIV9hw6
         kFwgWKnjJhjTXYnv0sf6rF+9h4MWEIpKcasC80lRzxll+lgTboj8FWiyKRhdiCMAQW/t
         sWGQ==
X-Forwarded-Encrypted: i=1; AL+hErHQWrVW5sO2yaLsfgxXlrnpQwSUxwt3Y4Wxs0483Ij5JzDJMBuBkMNvaK2dXrbr0HREl9Q0gnuSuQaXSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXZSkYtim1mOUYOtX3d4GChkD8bDN28DncgebM64EANiJ/9CLH
	537xNmv/ZDTt3mmwhYpplMadO8I4ChklG32Q6lD642dFb9pwKYnU/kJO
X-Gm-Gg: AZFdTZcrAZtHAOCej1TmkL2/9LA2BFwv8rP6A2memt4I5SZDTf3arpcxleU4wsgVLs4
	4bTkYelGzbaVaABStHMik1LjmFnJ3I+QzYHy6QxB981y9/90EeP3/S/D8ga+qJnv/TI/1Bhj9pV
	wP9JXBkK82GX1sduqXhW11xK9TWF5ifkwDXs1ArSjfKFECc9s0lyjcYCwntORRdeWmikAyE7pu6
	0r3EGKygY0jm5Rc//aPHDZvLpwLfqT0caP6FGsU6VAG9ljOi2n4ze5SNg2IUHHMGa72afWOEUga
	GpZYhiDsXypy0dUYeDIiIv3UXqWfLz6e5u1Wp/d26c6hPxH2ARgV0/tnyt8QSsMx6afZEUhEyNl
	3KhNRnDfWAeT1uC4bTc8/pQoumsU7jJ18O1FVf9Y3XX/tcY4u/OV8gXyunaCrUyswBE7SNjjgsY
	j5X5OiKBPsGcY9VO5PD+R3cskCbvvxb6O2v7Fpwq7a+yVqQQOPWg3KgPA/tkLE4GgdpngdFeSaF
	z+kAziRRXHyLGAy1mmfMSbg1da2gINRolGFmybgMts2xdbRH/TX/lngThPJ5gwIRWxJrk9cLe0z
	jjVO5wwZWq3JihFBAQrgWvUXcb9tNFT6q7wyw5GLHZcH
X-Received: by 2002:a05:6402:c511:10b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6c16b071b80mr1601615a12.11.1797007702141;
        Fri, 11 Dec 2026 08:48:22 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:21 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:04 +0200
Subject: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 +++++++
 3 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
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
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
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
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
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
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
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
index 8ad5d3947f59..0ac9e2b33c80 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -585,6 +585,14 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
+&remoteproc_cdsp {
+	memory-region = <&cdsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

-- 
2.56.1

