Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=ISAZpccK9zYtbh/C8oUZz1r8dMDORg66TQdmNGoCV3Xd0BB5vaiEzLA23NBbnwNY5E8U
	 KlMKkvL6W2/Nw+YxZ4HJluMZI4NRc46GPZrkd6/dSpE6kd/e+/2gSZxnElcMJwSpvNAbE
	 74e6EehVa2SMD9IP+6a5miU7xohIACrAvnB4fii5rH8QuvXLQUth6iEoMikpkr4QIbzAs
	 LWYRc1WxNf5TsQrxs9JQXiyN5mfYYoDU3s4nKAPy89/hoFDVA6Bw8jh1iHsaUA61bdoGk
	 5glchr0As7g4WKHDD16FC5PcgXul5gALZp7qjeUJZgrpkU5Zfh1ix83suu2BJmNRSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
	b=ptbK0Nsl1cxmbjWlnsU4vkrGanng1VuiHhHjHRoaWCzDymsUF6hOHn/2phapXm2yMzjr
	 XyAJct/ddVWPcSZs6VZo6elVp5t5aAFM5ATnVBQANnhXW69+NEnQATwDRlpsqzpADwgCJ
	 2Tp4UhUmoDgPoV/c9vFwcMqUuLySL8wF307pylGpkMXjx8iHu+Uph6dkiZYQABK4v/98M
	 1xphB6Clpr2CoIjZIqGOwEPcCTA98a3EDN4kQI4i4xX2RozTOkMDIawPoobLmsHT9yde8
	 139VtUtwFRDJByaplOLhqzxlok5imzk0ecxnDCaEM2nHzOfQbUog4ZTGPpBCQ5o7VQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC2B606A338
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC2B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=Nx80UWWS
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598f0c533fso133483966b.0
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=Nx80UWWS5VeiDeR0yDxsXcbSMTNV0F+CVBGh0mq4xD7s+nGXl4/DlmVWIRkgWLSqJS
         PwLdw/8sEGkSDQXK8cK3JVciqFCth/f0RtrpBSmh7+CFScZwewFEdLw3ieBX9Oeolt66
         aWXPFi+TqAU/KWFc3uSEnkqvLKB6Wfp7vqkwa2y176CWZIkyvowKFEL3sgJOh7mzSF//
         oXoWWmUpRLor6MiI10sWI1c0TX3vvd4SHSTm0MVuQZyFiSDsVPO4gKgDbjF7cEhTsfM0
         EsPXqxb5z20nxe2La/iJ34qIjdp3jQVqnPTH48988FG4Is6DEYEj0ShBaOrApvSr87Gx
         gurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
        b=nZRvOHs4ot/cIOHyK/stRGuLtcsXOQeAnxYdW6PDA0cZKrovznt5VIubsWDj1IpSTG
         hsiSnFGvuOYmKQoHP4iM/yMMGENO9Qo3Ki9dJVz6DyV+nvtsT9iMC0TP1yvNM+G7JT4g
         bBVg1yDx35fX5d6YtQE4aCehjz2BHBtSyj+k1FacZqqArXGkrDuv/MMiDtfB8AiG+I5T
         yZC7+RnWqiHqhYQP3eBHm4hPpYeB7E4gZFul0dNw4KTx3kx8tuJ+GtojJycFRtbten0F
         Uf6DabOABXzxd/S7jv046fL9MO/IQgryZl1E82NPL9SVGFPJHwbfZWBJ0aKxLbtylQSt
         uqWQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ1rTRcwUlEx+XhmZ/SJandH8arkof4otc0H2dFIAwkC5DA1HEtn3UNcWFbqUSlJw7kK4HvLRBP33dGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2nJaYq8BYjmoqE3i1iRb0RJ8mLdQ0Yh08e8Riw0HNJfP2Re2Z
	otOu6s3sOp1ylx0iVXL91MOFTqZsw3bN4kRvgfxKxIEZq+YpO168sSEdYYJEKad/Gmo=
X-Gm-Gg: AZFdTZf3O6JFiviPA0M9yl+5MLKFF7SXuayrlGf4/I4HcmnVUJ2CIt9sxGVGSKJ/tMp
	i/NmQQZlRVmSjpQIIwvKDmkxa5hzNhYj+3hbyEYZiv38woc6ECA2iMhJsc1/c7cnYkMm05iPjh9
	qcKYxYq0AxPW+vKOQCOOf2aRjhdwyy7Daa7ZELB4mp2rDd8Qqk5Q89gziGmLCW3qMlAwAj5HN+G
	NhwbmdkHuYGKACXeMXBtMj2qhGgCRHK8ksAPAn3vOJ1UOc2+XnRu1AL9weNfQkHI0/Jdexr41Hm
	t3ZxxdhMoUAGfVwxWg2kC4vttEIJsgg5DQqQFpuiMMl3MJC0d10hIVbG27WuMxqSzKklgrjaw/P
	fXFeDFqWRMRPdR/jxqq4V7CN/33cREiAgXEw2xXVhSc6tppWINcf3m2g0FkwcmJRH9Dt5yw+be5
	fWPqyeSbMHdqT7rDWx72VanZ3tAgnXqu8w4iLKzKKoBfEl5Yc4mnFJMmAgpvAmEp4Emtvyo4dka
	oaCesn37cwmMrf6Ql89Q58lGiQQe8nE8+G9Mk4uQmo+WZAQrYoZtkbrgfnkG9ENPYEkE1LhkQyY
	WusQDBPGDQL3k+sGbdeJJ0t7AIghxc+7QpcGNPUIojqIylrLNH2c28JYz88lCvDh33yFm/0N5tO
	K7CkpUk+fvnMIxPSDhMLM4/pnwCUH
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr155251466b.39.1797949943429;
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:16 +0100
Subject: [PATCH v2 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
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
Message-Id: <20261222-px8618-v2-1-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=eFtROkGJrJ794WR+ES7p5UCq2S8V+n2kTJmxSRUDtoQ=;
 b=mAwadMA5Bn+aSYRwPVK7/VYCObpZssfbz6K3GwhH5pAo/KvnApgg7YRYSTrUu5uQUZTn+8Mb7
 IXXSPtHU9tLDNvdhAHmXbFgWAsr9lCXtkONHU8DMojsPqCiRCYqaBo9
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.56.1

