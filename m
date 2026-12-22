Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949947;
	b=VuZR2MDyJO2yXoMelYmc2zQbTzwx5hANczzAU1JYms7cKKY4NFnc/NS6V02qq26gsCNQ
	 fuvwXx2lU3G4c0IMbEnqh9tvs//bJWH1wmjtQTmSCb5B4WWxoWTcdEGtVfRu35nHQ0WoH
	 iXEEQi1ivLqnFz8DVAqKqFcYkQRZBGGKcs/CLJFSn+08u8JB/3T/5e4N0AIAK2zVAfrDb
	 Y+/Tz0jJCg+fCk4VPfrNbAElM+mGiU/einDAY14hqhNEMZCxvm/IvoPT569l0lmLyWxv4
	 VZ5p35vrgFakCfvtQDPglUTFBgSgiOtQrR7xGnjWnjOisaBerI3oKn1J623txseOxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
	b=sLe3sHMOKwge297Lt8USn/UxEVrQHb9puoSGOBrFgyH9Ha5E1D1bJ2lzJJNPL3RZbO4c
	 YxtxdjeLIl+hD3m+2tfZW84teEQI861wN+pYpqjbwEMUIIe+bF49FrA4qJ82GS51YkTBA
	 FAFccFlBviqCGRlsODPRpMMsOTrL0LoPRctIPUs4sT6cENOapfr2kALFXpPu2jB/PR8wu
	 6j9AxsJj4hYS9zVM0tVSxnNnx89Ft18OrcQwXIAfDc6UXDR0W2aCZELiR/V6SdOsgfBhN
	 AxJX7I9bFI6jo+jAFgJCtP/ds86flgDFqAtE6nxdAG8I7sAK98tJEYYeyptU1VEIRlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="M/Z17pww";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB8E606A6AA
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB8E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M/Z17pww
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598e30a5a8so132263366b.2
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=M/Z17pwwS8DDtzweOrcbPftC+cpi9KltraH3cd7Lrs7jgyHlGTWzgIKT9ZfVRMWXhx
         pVk9t32mLCAWu9ojD0F/1iTQeCALkUk1Ahob+7AGKiuz6kMaXzjXXtxjGYIxrrCccqrt
         TsIPPqyfDLPqkMJitRCdAQdjslUIKIpJCL7ygwW0kFpoy+tj7R8MAw03pDrTpkEDhT2u
         fGdh2WWMEporj98m4lD1ZI0uu6hfUkOjUAdM5yJkrcnM4un08UfqnvwqRw8RZdFGRvmU
         VQZzo8SI+9U90YT0o4lVR8nfwzZi+RaOHzroCUTzsAhn0862jK2Y7clP+U1tsx5Rp7BP
         xWCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949946; x=1798554746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=GL0ofpMaISq1QjcJJG+vDTRwv1dGkU2emooyhN6sKEV3S02bmMUbrPUKpdNLyM/u8m
         K0DMh6pW8Dxh8rbiago0V/Q1Uu2GgJIK82B256mzgbvz3Wls5NsQA6253SDPH0Cs3INx
         vE9QX7VDmU5IG1QSAn6pVgRv/FQ4Mtl3Ck4u30HVYCkT9x8wxpmACsU9jufwhSv3ietz
         EbOfHSX6gSiG0mCQ1Rl+mz5vunrRlzGEHo7S/zTRF6s7cdhqng6E66IvxQBazNKQDU9t
         xINWuOIabK81geS/UpfFWqoCv2+5fla0mDDd/8ZV9/4U7eb364UYcmDh6b6VKjg91klT
         Myxw==
X-Forwarded-Encrypted: i=1; AL+hErFNTsQaAZ/oGFjlP3TbNaiGmXvaPjX6ZAoFN85zvGyS8QX2iD7/WhSXPi0uat3TH92oiK988Vpmzbivwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEntkR7bHwgH080HAaEP4gywU1d9cRAQiHdnD2724Rw0nalyL3u
	1txaWoyQkKULnpslaB+/F1TCE7HisebRgHxKy9ZTr/NrBbjDRjYuPTCXLN16T2cO54w=
X-Gm-Gg: AZFdTZd6ol1p5u92UujPo88KXP0lKGJCHLSvuWcVTxAkKuHf8gxRTQxXzBuiKTTmBLm
	/Nk1gLm0CBlkB5QFN7doikZmaC4MQM0T+O1Dmz6t3GS2JQVIpN+1LZwdAxfcpliQ8F71nh8fxn5
	GMMRBtN2zAcQnYa8oBWqAiOj5vKvkshW+lUnDwqK7E5J/CMlGq4dvo9khCzO61ILlRn67krVFf2
	d3WN2iFoHUZ/DqhMFS8l1L9qSYhRYWlJZ9V/resgH3GNYphKc+MSV1kH2RDItujO7pKomlevCuq
	biu0mX+ZL2PdkQrDXZblNVrLLQrIoJcBjpDvro7LLjSYKGNTc0k2ADT2DjXj3kzo4t2OeI8M9+/
	XLY210YiqJbSpePFJ+v5DxPpHU0YlrWxZXKODr+v62suMRtEJt58Edf+M+P3cvvs3tYbH75n4lz
	uZdW64r5sv4K0ZSUDEO5w4iNGLKPsiVxL1JiAdAObdZQxRk33HMnjvVf4IN5ATxER51ulGvbfr4
	4WmBNa2vMAww6ZvHNkhDFD2kol9VevfkcRWs14UKS/wCCse3bi2vjPs+lgz1q68qyPpxF+sj8JP
	Mrr9QItU5jJC5cIQm0AMD1+3hMBpsFm5x/9ujCRmT2Cl19gBo+UBhTpMr1T2YtJgzb1czeiikDE
	sh4b5ngbOtZJS43QSMd7rYScvgJjL
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr166164866b.44.1797949945676;
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:19 +0100
Subject: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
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
Message-Id: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=IyYf3RBIUB008JijrECAvqNTttiKCCR64IBkbhSCW7s=;
 b=sNmATVcfZC91lX6iZawW6OECB6P2kPPiluSSucy76K8VSzMuCegN/76njm5LTqozRfomaOJRy
 Wcr7nsc04ADCShcX5jN60FS4TFr+lL1R1ddKLEnorE4YoRFkr4n7Nio
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..34334fcb9896
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description:
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1

