Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854074;
	b=wQHeIf/V9vU3Gk8jqbC1/Gw4RXvqpRrARxNRzjjyQDWnkMPfZt4RZDNFHGUzu0vMtwmG
	 2hE7Z0RrNmC/ztpOQeL76TXcGct4ti0ff5FNVA291NT8wCZZPcWnrB2Rtdt+qx4ka/YSD
	 3lOnG3qSf75rY/cT8VPzX/L1OAzRIDV9cjR/jfHqMzFYALszPS36STqBRu8TxS3Em3nmC
	 riS/T3RKwKc05L3CiNBXczeFxkT9O0G2RJ5BbxKn96DIgr1ZmGraFmZXi2LGnezqZBMzx
	 39VyCisFgYRUVQlBpvSIfTYxfasxQChYQvYImK7EvnAcLt4mHTiPgHPDmKxrUSaibEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xSMRYHCGUslhMOs5ljN0lgLNlawwYfAeDf4yH5rcRDE=;
	b=XrBLmmaWXILCLEKTWBTlQDCBsGsFQu5QZhMnKJcux+q1HUP5gLMKIdNpeJXICh90mJej
	 qMFN0TTtsAvXfmKWK+YHqR8siJ37w1/f8372LGh/AKVykGox4QxTvr5AUdsY00tXh1iVZ
	 J77xal9VCxESgYKlw74i1fmdTRNAWFLn+r+ahO9ts2bXR+xwEdYTIoLabMqjetXZQnw1l
	 CZ2/+D2Jo1v4iRS4U1bnoS9iF7FYF/z/kEbPqNHZ+FZ1Dnrro6y1oW17DTtJJl0in/zuI
	 FpY43OV+RizFL2Ea7Izewdzt+gZOm5U7KI8AW73rR2du2FwGIVqgKWUhAx8ANKPwX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+hXlgdU;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79AD606A330
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+hXlgdU
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so223329766b.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854072; x=1797458872; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xSMRYHCGUslhMOs5ljN0lgLNlawwYfAeDf4yH5rcRDE=;
        b=w+hXlgdULD0KuFEEI8vVK3z6Q2klMMRm3ZB1NhMG+47YUpJQqKv/vxmNQN4zz+M2Jv
         9DS0CK8xxubUqD98HvvS6vIxZOn34VWE2aBGTxS0IwodN+2JmzcM3iOBWInHQjWH7+R4
         RMB3qabfGquwDBqVkY746MEMDdO5/SPlBLjRxzWKZsOOjh66MfwnQzGp8CVhratsQ1Le
         D2POQ6gq9QZ5fmHSDw1ILkCR3JY+Us98/JMsMrQYG4FbDslmKswGtE8yDnE70EFnTn9t
         FqVSEvIkTTqVYd6ID3ify9dAuznf0ZfCpulM1UduCdni65dJXsBevkwBGxEaF+qd5V7S
         F+9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854072; x=1797458872;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xSMRYHCGUslhMOs5ljN0lgLNlawwYfAeDf4yH5rcRDE=;
        b=XHxHHs10CK8PWeJS7p4o4D2FL37teypZVB+7ZvcZww3wXt+J9BZVQP6v8CuJtEev74
         L5HTUPBzEJ4eEfKQs2gKZMsYWYqaIEM13Q2bSuSvXYE3qY1yJVWgod8qbfMmKJ5vg5EA
         8ERwJ3w2r9Nx/6lIajc17h+GQbsS9K9dx+DZL/fKwgM7uiVbZ425T2TDwPQz7haM0bkQ
         2puotMXHmz8xFKNYFXfgHD3tcfAvouSVtv7pH7W4l2sGy56RDsrzrwgusTxVMJA1xOw7
         +gLamrfHj3wFLOMP/Rqs6Fr/ZfYH5HffFsgbv7ETcVhviScm5+hpc11E0SjU7ZNL80I5
         pyOA==
X-Forwarded-Encrypted: i=1; AL+hErEpKdG9oc8giKKD7iVarxlBI9CSYtCcwLRIFobrZQoDHpXxeQZeC4k8gfLTzJzLvEoFKJUVxQxWfj+0lg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zDAzbGvCS11CvDZTO/zas9PcDh+qDIMCi3PW1TFTV2f/qSiEB
	tkzbM/HsmAiTHCIL6nJaqFClPlFI7TAF6z6S6saxfKdDU4hB1HiCMKeU
X-Gm-Gg: AZFdTZfIjJ4PT2TDDcTMxDb2Kt84kbQw0ZBytKgOOEZm/tpWuV13Xi+gmvl4HqK17WT
	fzIVz6XOHY/jST/pQID0vsSLvvWn0v6X7AILj4c3ukzQ3+UkY4A97etXf78jrPNjP7uhbL7c1c3
	cCuPXS3d/PxCRg5LvDS4b3Yp0nh9DzTNNEC3fOgkRhEUb/6EEzYQFKIC/fyUfzEriIQxaFGV2MT
	oJNqJf4O+2JI91GtWahrjGAmcyboTvW7h9uBLiFSl7vhu0dKmCJMWuAo5QKIHsEGqrZlxlkPoac
	UtxoEYYjtPqGDjNCEjDxmhPib2+oAp3Hy9H3fErpZGl0TolX+wqgyEhHd/nQO0Jz5IpkMt8Q+4i
	L/XqddkdINs2WXJcYWepM/SdIzZqK+kks+LsU1P5JSwY3zX2sowy77bjaknFy+erxtKJJ6lUzSM
	5Bar6jGdE5QkA+NFiq7/FVjMHH+rad9mr4eElKc9+A1QcnPqRJlN6BpJuPupl0hckm73L4q7K4J
	fzhgmH4/WjUP71YfV58p2so3KqQE9UgdFYivqzL20FZ41q5ACdeKSWZapTEsq6I07WPXZogC52D
	BdR0ec25IddEKwM2Im0kh2ncx2MRmo3yKdRnz2ZSqQA=
X-Received: by 2002:a17:906:f186:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c55965f36d8mr244808566b.42.1796854072036;
        Wed, 09 Dec 2026 14:07:52 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:51 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:41 +0200
Subject: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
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
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 100 +++++++++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..8781db28a203 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -692,6 +692,11 @@ ipa_fw_mem: memory@8b700000 {
 			no-map;
 		};
 
+		cdsp_mem: memory@8f300000 {
+			reg = <0x0 0x8f300000 0x0 0x1e00000>;
+			no-map;
+		};
+
 		rmtfs_mem: memory@94600000 {
 			compatible = "qcom,rmtfs-mem";
 			reg = <0x0 0x94600000 0x0 0x200000>;
@@ -3067,6 +3072,101 @@ npu_noc: interconnect@9990000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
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
+			memory-region = <&cdsp_mem>;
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
+						iommus = <&apps_smmu 0x1401 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1402 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1403 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1404 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1405 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1406 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1407 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1408 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		usb_1: usb@a6f8800 {
 			compatible = "qcom,sc7180-dwc3", "qcom,dwc3";
 			reg = <0 0x0a6f8800 0 0x400>;

-- 
2.56.1

