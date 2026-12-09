Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854066;
	b=LFczQQoIsvQbeoatvQygtS1UMPnghp3OfYX7D4ZjI/bQH7ruFF75rm6T3dQHCOaoxza4
	 CzALgjZaKSXX58cMno5Qd7hKJkS/YYmDbdSigfUbsA9nOPKGud3jhy9matNT8IpXVlaZ+
	 5f75SVyim4irEAjErzzCRkBv0ylp6mkAQz/YsEYZzVxdJEzAmnH9LKmLkgkcr6alK2Qgd
	 K7uFEf0IqsSTFXHmapKwlKV3YfTjWag3fmdxV9034QpUlpe6s7QUeLPrIHbPM0dzJr9Ci
	 UbaK/lvhjbd8n1Oy+zrFqA9oAsHMvxsrUE+IarTySMP3Kk31C/d1V8k5sVRae4ogOFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
	b=ZG16zL1H6t3EAbcH+8MPhARMKwTq20ZCqTE8BZosv4DWfpqnej+P3e3GtF1eY2HgHJQy
	 9m1rPbHf1QUPtMEHCT1PXgcR4IC+fDcf1WvzZwXYYRf4d9m3nqRw4K60E9kNg8v+9dtsF
	 vUhtsdjX05e3iFmuC7h0uykdyI7lqNc2NrFJZQKcltPjQMlR3URHVVXahP0wY7hGJX6JV
	 LOH0xqmTv0YJ8rh80PLCPwvaXCiq86dfxgqZ7u5VSIQHXzy+LrsMVnIjOl0+nCeeiydRo
	 Ueq3VKYL2d1Cimm3NfOmK5Z3NYkpBGgdXcXBA8Ob6K69Z4ye4XoXKs8tA2cWMH/tQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF7C606A336
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF7C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso230678766b.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854065; x=1797458865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=LD7YM+XhMASA3HiTp64rLtsqbeGBmMczYieXzJkbyxao1q6jqagrypqitjgkQHm5p0
         NpQ8K7qeC4Uoneg48TBc4kpp4z2FvhovoYn4omg0nVSJ9XKDQwqLqeMnAFcCxB0TtvKx
         c2LO/saGGrVX+6dV6wHnDS75jfQJ6fqtjg0C+oUrhhfO10fMvvXD/jrO8BTWYArl+BYc
         foXL8zrWdB+myjcDxxDABRoSEqQ2ErmHqi3lDXgPmZJS5eFDB1jSQfLLg/gq2HX+X16c
         LVjTq3StobzxiXMbmMa4SM4q7zL9u58WcUEQY5TWxyRJtkO4cM9cn57w9cAPaI3rM93e
         IULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854065; x=1797458865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=uziAYHsU9UcH1ZmygWy9Zv+cuORWz2V5eWm7bZG75Id5mwRm8+ZtnFRtXIN+I86qpc
         7qV/OQGyNrGEcjgACmWjvcHIL4hs0Fb9klX+XwW0CrfPHwg0+nOqGOKI7rvIQZmTXAaQ
         eKvSYMtiMb6nJj575Q2O268fQz2lUOfm5zJ5p313Z0jCc+3aC6+/nLsqd+NkUhMwxlrP
         +Z6L5GRxH1bmDCLB97Pt0D0W1h3EuYeDofdQ9q13Vp2c6RwoSz0svHm+q2fPy1dyI518
         7hNPRe2WxgnwrL4Dd2NlifMssGBKKdVHiClHiqBtt5mgUpUL9GaZmeYAHr3pVKzYeQDh
         Ynow==
X-Forwarded-Encrypted: i=1; AL+hErEutW35Vzg/BAxfKhlx5RFi0S/DPOc+ZIRAjqKFSHEoKvddm0+00RYVRhU3MfsuoEpOM0zBsKbtGwtFiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxladUzs53HeAfaiqFKI9VoV168xv7gk1mq1z6QaNcEOKnnf8M
	shrrbcpKlusyfVs3ezROYepSAo+lNxa/jfhzq+lSjbvTx2a7dlJ9m0bY
X-Gm-Gg: AZFdTZcSvbhZQuo/2BuebpOrFY4wCNigCGDNGbA0rdwldfBzuX5gg3C/hkyKbtX/9PJ
	tOLY96S/j9rthTZOzk0KCWIGHR/jsCiXWzlIQM9eXUgQ5vQg6T1EMe52yrTJHsqskNxNVB3h+5T
	0H3+ewFHALljBRhbUNl0hV+MQ/CGXlQ+Pgs4AOj3MISO2yCjKFhsRzU9ycrxz+yO/fGx9n+oo6/
	5dYq11P07UCRTIQT/dbxYMGjyU/A6fnCLdgaF7FvjeuK2jCy5b28jWVGXWtghoK97590DB2QSmo
	d8fBI+QWgvgC49wRRwtbSs4woiTak6JJ0htNbnMKSC23erlcfEza9///Wu6P9thCQWDWTSww7mh
	njTLTvTNJWwHrsL0GBz1m9hc5GxlO3xJh+0VbWf+/HGYDPWm781zXGMxTAVrASICtBox5U27BBV
	KktCR9K0eVzPrhVSKwK0iabRTRVWodqgM+z5gqHFl//vPlnJcFB4v8JS8zOa3Zta9F6OBridCYj
	QjMqDY7TJcOSXCMsdB66jqiQMP1N6hEXweAx4lhbpnj8rIgugRosse0Z/pLIAjDySC3qOe5IdPx
	db5E/pCezwoSlS91cnZ7wtXdeZMWcind41BCQsi5NkeG
X-Received: by 2002:a17:907:6091:b0:c55:8a36:5c38 with SMTP id a640c23a62f3a-c559644b54bmr373966266b.11.1796854064734;
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:36 +0200
Subject: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 3 +++
 4 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
index fccd0931a969..304117068a55 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
@@ -431,6 +431,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/acer/aspire1/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
index 58b93c49ccf1..d58ba3f02d43 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
@@ -275,6 +275,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/ecs/liva-qc710/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
index 560a650b0966..1896b4ef1c57 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
@@ -421,6 +421,10 @@ codec {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &qfprom {
 	vcc-supply = <&pp1800_l11a>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 29e345a6a13f..edb5575976c6 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -1659,6 +1659,9 @@ ipa: ipa@1e40000 {
 			qcom,smem-state-names = "ipa-clock-enabled-valid",
 						"ipa-clock-enabled";
 
+			memory-region = <&ipa_fw_mem>;
+			qcom,gsi-loader = "self";
+
 			sram = <&ipa_modem_tables>;
 
 			status = "disabled";

-- 
2.56.1

