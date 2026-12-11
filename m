Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007701;
	b=PZqDklj3ttWzxJMNFgLqzyRANJPygusYfdWm19Cs5lPXapK5fQC1ui71Vm3ixX9UjMuE
	 IHV+310gJ1ByTXYaelov5wMdPRt/d5rSKqg7KJoBF0K4d3KCVSrOvQ1kEjcEuU69VHalH
	 oiss4TPdh0mBPn+QU7UbAknbS1De5aAIRoWQ4mlvSJctsYkavMj8lXFw0roPx5bnFCxIc
	 qfJPnjSxhmW2Ja76HkpRTn3GY1RSkEvtz6HCH5hEB59RXqSTQl4+btZhpryJsuq4D/tsp
	 wg5zzYbs10/OKL4kYD95V9gDuaW14PiNaf6bSioDrNoLRww586pmq7aTfa/VulUpZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
	b=ukttiNPubqovYStE66ChmFue+hg+zjD5CbQwwzjjDTgtA5iZtM8x0OnUZ1Fa3l/lPb73
	 /mrCa3GT3akVv+froPSG91FojyrMX7cwDNuJ11Glin6ofzY5JsI5AhyhmFynYIXsf3qK6
	 gTJo3vS9vq9XDvFakp78jPo74ffD2oTOInUjiRPdgrvwox+WU5VRiX9WNgHrt9Dgd9vLO
	 RcHSdPj2Gc8BTjY73u2QW2vppCjYUbbyGwK45C4qsxt1aF+LxIEO4ThD+C+jgNcFCuzhm
	 jZzOVp75iz7seaIMeB8OG+BrL6P5oX0vFJ0k8uG5QFTpgvyLfjZ+IzDj37G13nTEDFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A92606A335
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A92606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1482422a12.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007699; x=1797612499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=nEtMhQ8ssXfRC2LJQ3FtJfzSIejjW2CpVhZ+1gwOTLQyyfyE5JztRS6WgA50PIg4vL
         AODJ9HiyPnM4+WXB/85oC2utJ8Qt8fUWHgcoaTQJsokz0bjcxpy7Sr4FF4Wa9xm1bVGy
         kctKoq7zMQC2PhSknNKrqAf+3Z4kx4+oIJDwNTBJM9UcFQMYkxFJ0IAL2C2FVAib5mVu
         oSLWi3C624eGl2P6blVjTzZQPgTvd3ApCSza/Tq6csCO3jhubsc8lTIA5LGRBUwTfHbq
         Wzfx30TiGcRkAenRuTREkpGNiWidVKNa5BO+jw32au8o5zhTKLHlyzTQ7JjyC0r0aa1+
         kclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007699; x=1797612499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=kL/J0f62gfJqEdTWOcdHl4o05ud3gVqNNWy88wr8r/i0PuUUgJR3uw/nK1h8PaRGCT
         fAwaE+jAIrzi6aCUWnVtt+p+tL6Q8srK+p25mTHYhjEZ+Mtd1jVr6J0xFtUcZZBUNVR+
         BQsmQmbuUs0qoFG2Ti/ZO7kXqKF477974pAQyIkkmG1dFZfSYtnIZN7uQ645+cPIxXkI
         xE5Zemow8272q92VW6a0syohhtdJgOuhJ6IWPj2VR8eJjW5rnMhdxb9vDovbdlfmpAWb
         46FC+UC7nyDg8C1X/3NcLMRJNFpJ1+M+KqCo8aFCSQ1HL/y8Ehe9IqDKdyO6sprkCIQu
         4cMA==
X-Forwarded-Encrypted: i=1; AL+hErGdXqe+dw4c0cAPv0ZZnvAGodgYngsy+zqoJQBu6vJBKkt+6aKjsZeFKnHMERgYv26GidGW3cOpcl9MsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhx7hCfXVgNv9iVmKrJAwSEeNQMFwrqYOJ7Bo+bfgEV6DAcNQQ
	4CU39QQWlFZFTsPqziZuUJz/c6DBIrX5Oak6U0waz2y/A34xMA8arQS7
X-Gm-Gg: AZFdTZddS9gefKDk8Fh9bEvbGzux+AUBs5NjNfzjAEd6Z87A0plYUhfwjV5RozMIGTZ
	5rhSou2+zNDamOgxU04D6lIX4O0xtgrSe40mQV0+IOowiaRe/e9fqcsbfjtmB3xE9M8mO0bAjF1
	E3ve0M/7TFsfJwaNdC/9+v6wxiylepo0qdRSufBY/IfJxdwBIKBbPPN5yUG/fgSNaguUWAKytdO
	VXui30nvDG6G0g8Y0LsUcyr4wEwYLnC6Wx03R/NbQ/sKYxe+8beeBy3tNXWAUKOkqpubiOfcAT0
	9J1fddjW9olAYyWwejKH2am6i37hzv3+A1CKNWmAnBzujozbyxGCD3QDlXK6tnA86GbWYbaw0vN
	hXTwWM/f0zpQcy173jWADD0YpalveeN+JdgbCL8K8YKRpm4oqkh6SBdRKhrvSwIHW+Lp89l12yV
	ZMBawWXMTlthLqflKu+6zDSDuHb2vD8lrQEYuBcJy6ZkE4SSNQQI398WfLzUZwxUUI1y5JBbP9H
	109rDeNo4++sn8GS2SVr6ScE0t7W/vX1A75N2bIPWrGMHvzbJoRv5P6xm5cJJSYFi527HIbKqOJ
	PD7jezqWZrkr4yFuvM71ujoRGvT/KHG0XW5S/XcXzbo=
X-Received: by 2002:a05:6402:a245:20b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6c16b361229mr1761713a12.8.1797007699243;
        Fri, 11 Dec 2026 08:48:19 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:03 +0200
Subject: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 93 ++++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..59e32575708c 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -2829,6 +2829,99 @@ apss_merge_funnel_in: endpoint {
 			};
 		};
 
+		remoteproc_cdsp: remoteproc@8300000 {
+			compatible = "qcom,sc7180-cdsp-pas", "qcom,sm6350-cdsp-pas";
+			reg = <0x0 0x08300000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC7180_CX>,
+					<&rpmhpd SC7180_MX>;
+			power-domain-names = "cx", "mx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&cdsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 574 IRQ_TYPE_EDGE_RISING>;
+				label = "cdsp";
+				qcom,remote-pid = <5>;
+				mboxes = <&apss_shared 4>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "cdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x1421 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1422 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1423 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1424 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1425 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1426 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1427 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1428 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		sdhc_2: mmc@8804000 {
 			compatible = "qcom,sc7180-sdhci", "qcom,sdhci-msm-v5";
 			reg = <0 0x08804000 0 0x1000>;

-- 
2.56.1

