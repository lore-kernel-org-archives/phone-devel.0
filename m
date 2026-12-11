Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007693;
	b=QAd+w9JXFnFgFbF//C/GEBaWMOZ5MC5x08no0zXtaTXFRWhG6VcnBoPvvX5sWBOuWaoY
	 rRUPP32oZi4/xE+BrrRid3IZhwFdofDFIEAbkSk8u+zRsVkM+gWK62adXfTu53QQKa0tl
	 arK5WhDrEy1MVkUR3kf9oxlg+nWdNwiCMFWch2PvtHuEoJQJ8MtKOiFmTAg/gjbUtSubr
	 Tsp6U1JM2UoaBCS9RZI3C9wxq39WBvpjeCHwm89tSrch2fBmb9ihKGuwflHEESyXzM6Wv
	 eDKYsSOHOuvq9ruN4CxvNUXz53lmjPO194yPFLXXBCy9z8+dc5OnwDvMVhsfeLt4dcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
	b=YrGVtpfFMNrlXpEo7gBURGTkGLmuf4QOAkryuzS1kqm3089jsOWizI9QSPzy0L/+kmRd
	 ZytVckTJcB8/sOgx5oLwV7KzcsRN8KdXxIZaQPOcgSKztcdBk42giqg9tFEQGNPg7OBdb
	 rdXuFfd/y/Xy7VSRiRT4cimVgQLLq5nxc2/Hw5huP3DkFlnB6DvzeqDdRhULqxh9W3zNF
	 Nx3bvWSpWrl2V6IUOKbJzlk5zdCrWNczpqnfi00syTd0WegOzoIZaEJGk4h1OfghjttKx
	 sfNv7k7EJMvVe3gb0vNJ5FD4D373YdpROo9bTQmdBLt0yQhsGrfYTsrjS0O/p/twf2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B02606A33A
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B02606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1352153a12.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007691; x=1797612491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=YNwwbe5FXknN7Bs7ycFby8DIPy4T+ioEt8l8C63Phu534CqCHllwgcEGo4XYZKAaiG
         Fm8zWu/VZepEfwIO6wEEpaRtnarcGFggPjhNY440lNXNrvfdJxNQ60PiV6menAJSoIOu
         xUqFj2OmrvlHJGqeaps1DhIaXMgC/iQ1B6JhBYBqoEmvFWU+Eu/VFs1OK/NGAUWBvMo1
         IJC5EPQpmEii2bBWiWSnp7v2EnQ68xLneoRsNncipJ+duX6NybLpF5TVPFVb+qP7onEp
         UjSpG/9k9YSTOTXrKlLyFE+CCFXm/Y83y/DGTDA1vC4qD89iB6D9SPXJGY60ntso3KCX
         ar/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007691; x=1797612491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=OiZjezltm467NAiFrdouiLEitnMMxo+Q+5sgTB1NU0bI4pVGiFgss2MrdBCzLpspK0
         G4+2UXFZcrF0Un6U4ZKT8iu2a4DHXfdG+mFftTwjKjNcHwDHo7EW1Ef0e+6rM4oGp7Cl
         WgsFUOSnPS6mfzf11enlk2JuABLLidi9kNDd32NQOxDX7VwsjpbUsKBjImlw5LwwXbBN
         wMsEBPuPLDzmyXszOT1/k2b3vJwvsp+y8WZUjXHtj6jv3MOoZi6cuVfKxDzQ3qOa6uNi
         KI4YiBczeKs9Fx/qxltfZg9O5p7/kwfu0cMMb5HDifWkE7M2IbTJPtcPoYgHJdi9BloW
         LH5w==
X-Forwarded-Encrypted: i=1; AL+hErEc1jlJNN4vuA3XMMPpYAFHPPbM9UkoAchrH6+KS1IGSIya2KdI4feCdYncHVGlAZUfisrrS0yfgdOzDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlprU8pIa3G+YUzmGJhKS+Bbt3jU0BKbSKq5M/8unRVmZinhOu
	tys4gqCt5jw+bSYDvI528auC9lZYP8aqgXdYppEqTZ+jt2APCQJs5AKt
X-Gm-Gg: AZFdTZefs7Lll1Uk4L48+DyuXN4VM9eHciI0NOPPDkiJTORPoFo2mmOb45xlQZtaG3a
	YhQQs1wu/AD1nUBQLCixjEOv3Q1Iuzo9/JCOi/n73soRw0P5yEWXe+XOpUkj5Zqek8SuxXcbhtL
	+EZs2k9kweFLn4oMLL2N+7w7ndxc5bUi2f62j/N+AndqFH5kLLKGpHAFWEf2FlGzdlyvRlCtIV2
	2ozsYKZFfq2S98C+SK2qtb4LdeiRNcISaXPijMPnvaoESBEs0g8ccBkjHV585HAWfAQKcxDm6wT
	S2PqI8/FFv2u70sAqPUGpTOO4VY9Y0Zjupl0Sri1HHi6HR5Gd6Ib2dMJEe3Ecqu+kCI++wnjmDe
	G/E8xNFCsWkJpntRonURU0S1dQbOTrgw1s9rPfk9p3hyUvNGm/Zi/dITsvLIlz+j8W1KfZlPpJN
	RaMo8y6knV7YnraYUesE8hK6WW+pKOfgObVvaT87yVqBMBhNjlvUXF1Ddy27Plvq++4zA2Rfozs
	OMBT2RUc5PWN1mg3qkx+WciV1XtxQQhO2EQIXfwSghE3Q7Ngg1xI/3W3JWnewo8Ersn0H66v6Oi
	g+k4rJRbESn3sMNeiCOiXAfH1rS+yiDlhuA5VAWlGAA=
X-Received: by 2002:a05:6402:1357:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6c16c7bcc57mr1565200a12.20.1797007690702;
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:58 +0200
Subject: [PATCH v4 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-1-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

