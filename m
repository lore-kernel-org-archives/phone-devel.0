Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196850;
	b=O/ltWzc2Q+HfrlWr/2F/7dFVo/0FnjwbAc+yAEjudOCPKpf+NQeDHq1fDL/K1EN9C0A3
	 noEOBhFkxLTf+YptZ8XtXPv4foQUhM/eObgTdfVhl3GcJIL2NhZCty8JPprkIuwOI6IdK
	 KW0wate4ooGdRZ54rTKjS6SdaU08xU8XWtgV+zJdXShtMypJQS2s8GBIVNuD31bM1S0JL
	 Nn1OjisVI5B4CVMxYEPw8XZllhAdK2qtpBhJ0B+6XmQ2TYx0ZXEzKhTbWBWPzrvKQjhKB
	 21ChV2CQiQj/WYsX79NEAqnAup2/k0oXpib4sCyCylrvjKfrTWQ4MNE0JCw5m33tPhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
	b=Ujaq63fNgEIZxDT451ludEj09vOE7omXi7dMAvH25DQDWHjP+0IEMnji52+uIBdXZMEI
	 68QS8U/r/kMBCT4DGsCE+pq0W+MIWas8KiloB/tC9E9S14nM8Z70GVl5tKWTWSIlKSXA4
	 KLgG3fDyd9wDQOeLYzusG3evmN2PtCoh+C2gl7xW9LLyj8Wa+r7tp1VeEeKSi6isPcGxZ
	 uGWGuIbQnkK9R+1GaVlBrPJ1yM02xTZ5pVbvZEnlolUoPCHyojHTKzvZMTjH/c2S3MyAf
	 v2OX0HRjfp5wTnAmIiJERCsenzO9hm8IB2hhBFgxmQZis2PbIZEMUCibL7KNqpQBaUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcegcNvY;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F82606A329
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F82606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcegcNvY
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so354637866b.2
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 13:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196848; x=1797801648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
        b=JcegcNvYmo9XJJmK7KFonz0JOkZdG1RACa/dERfO2s2o9w4WO13BNc866iEXV+EYIU
         8dx6DooJNk+z7kvZ7+xoNqZW0LBh4P7UQ3eGBxdE4HK/2cDbnaUaDAPL8Nzhb4LisfMC
         R24jFfxy8dJQN3/iQBsxMt2fv6jH1sIT063OHN/KAkkC06cfD3zxCks/GoCn5vERMK9B
         np+Fb+khKd4Dn70IWWn5dYeFoZZKMg+ge0A+ahi74HGzCgtiU5chxSOn01PXXtWslErp
         PSAZmamT3XL0Hg84Sd31t2FuQd8ty37JZc+nDAvlHErRob+VRdT0kBzXzEp9pebuewqE
         JFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196848; x=1797801648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
        b=G+f6qOZzESqDTvtJswfvlev72Gfp+5cKSZliDpirzWbD5ZXYWKw5HfGhObdDkJO2Js
         86VMMnAIhH/vKl679B9Y5e9jkUEJLz4kvWn8O3dpXqNPE1BC1ou1jbvkYDw/93pz5SHI
         iUaUxGmlVU1H2gnXwMLblmRMQcUGRgIWRaGASeNQv6cWRAu5bCg9nGgvyuVDGk3K4of+
         q5K8H7PnpGzu8wmT02uZbxcHOjXC+CInDRYjAMVmuM3ilUNF+xdcdXMu5LWZNjUpstSO
         Fp/Pq5YKD5SlsjOmUrANTFqb3GlsiU1fjT2y4Jw3ImmqvE3QnWwz898OrjPNX+8CLNxv
         CuVg==
X-Forwarded-Encrypted: i=1; AL+hErHwenvBTt37SEgzOwFjQyB8idtp2ycHA3Y1iniEIBJy8djI1XXxkBrKItevEhsdiyHdN6E+Rjne9eljAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2o8JpSrNh99uMRzQ+LqvTJJJNM5whToqPJf0U4gsAMp93hLs0
	atWICqzRFH7UvF6AK/zxDupz/V5ue61wf6fE6PehGeUQp1DgaZ9D8nbg
X-Gm-Gg: AZFdTZdTN5SzyJSdCzXlHdsOEQqPl3jQ1kr3vGcKvf6/WeuLDfk+atyIJE6jX64r0B/
	WrDtcxBG7a6wWiB+iqNWJV5X7nQ7D53nVHiQ+vhmiW3eBNbB0B5TY2/5X0C8Ky1GkYz0cC/gsM2
	QkScNRkXDzLksxTj0wFHAU1TPQTyWQySTCnDlirzjjqkRrTeisDeXtWIHtElmRLy0rMVBtQeuHi
	qS2bZ44s6UuDZHDUxXiurGSe1AbpbTRf9PZGCg54ZfTyTbHuJgExFGWDd/D9g3S3kYvbroR5xPA
	GzaW9hA0+045EB2IbfiupgtpF59uL2NB4yRHhBqgxEWzvQjNmiRtflReAeejEzSmSffDOhZTgTP
	GTbBgenN/8i8zky/+3gW7JLUaWZm1dLVkaZLqBCeTWeCUcuA7GNucVYgNWmj7XcfcvP1j5EzRhE
	57tt1m+UepwPGMUvRVsUuGR+9OY906KLpKvCEulJFePUxZpAJcRpChc2XVrX+ox6Uj+T954wn3t
	GLPv8wmdPNKXlvsj595D0uqi6fteVXn4Z5cTeI4CpTJHOb2Mh2yqTMWWcIW0e3OL9ndwwreV7fp
	mFuHk6XE/Vr3siPMTyaD0BR8qt7ExiL+FNyNOg4+VfJTs7SqI9w5zTuv
X-Received: by 2002:a17:907:c388:b0:c50:521f:13de with SMTP id a640c23a62f3a-c55edda7365mr294316366b.35.1797196847825;
        Sun, 13 Dec 2026 13:20:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:20:45 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:20:39 +0300
Subject: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add
 NT36525 CSOT panel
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
In-Reply-To: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
made by CSOT that is built around the Novatek NT36525. It is a single
link panel with the same three supplies as the NT36672A panel described
here, so add it to this binding. Its reset line is active low.

The panel has no OF graph connection: it is only a child node of the DSI
host, whose binding does not require an output port. So "port" is not
required for this panel. The requirement is kept for the existing
NT36672A panel so that its schema does not change.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
Changes in v5:
- drop the new file novatek,nt36525.yaml and add the panel to
  novatek,nt36672a.yaml
- rename the compatible from novatek,nt36525-xcover5 to
  samsung,xcover5-csot-nt36525
- supplies follow this file: vddio, vddpos, vddneg (were vdd, vpos, vneg)
- port is not required for this panel
---
 .../bindings/display/panel/novatek,nt36672a.yaml   | 70 ++++++++++++++++------
 1 file changed, 52 insertions(+), 18 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index 5d16d851172..b7e077e0f48 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -4,30 +4,34 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt36672a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT36672A based DSI display Panels
+title: Novatek NT36672A and NT36525 based DSI display Panels
 
 maintainers:
   - Sumit Semwal <sumit.semwal@linaro.org>
 
 description: |
-  The nt36672a IC from Novatek is a generic DSI Panel IC used to drive dsi
-  panels.
-  Right now, support is added only for a Tianma FHD+ LCD display panel with a
-  resolution of 1080x2246. It is a video mode DSI panel.
-
-allOf:
-  - $ref: panel-common.yaml#
+  The nt36672a and nt36525 ICs from Novatek are generic DSI Panel ICs used to
+  drive dsi panels. The following video mode DSI panels are described here:
+    - Tianma FHD+ LCD display panel with a resolution of 1080x2246, based on
+      the nt36672a
+    - CSOT HD+ LCD display panel with a resolution of 720x1480, based on the
+      nt36525, used in the Samsung Galaxy XCover5
 
 properties:
   compatible:
-    items:
-      - enum:
-          - tianma,fhd-video
-      - const: novatek,nt36672a
-    description: This indicates the panel manufacturer of the panel that is
-      in turn using the NT36672A panel driver. This compatible string
-      determines how the NT36672A panel driver is configured for the indicated
-      panel. The novatek,nt36672a compatible shall always be provided as a fallback.
+    oneOf:
+      - items:
+          - enum:
+              - tianma,fhd-video
+          - const: novatek,nt36672a
+      - items:
+          - enum:
+              - samsung,xcover5-csot-nt36525
+          - const: novatek,nt36525
+    description: The first compatible string identifies the panel, which
+      determines how the display controller has to be configured. The
+      compatible string of the Novatek IC that the panel is built around shall
+      always be provided as a fallback.
 
   reg:
     maxItems: 1
@@ -35,7 +39,8 @@ properties:
   reset-gpios:
     maxItems: 1
     description: phandle of gpio for reset line - This should be 8mA, gpio
-      can be configured using mux, pinctrl, pinctrl-names (active high)
+      can be configured using mux, pinctrl, pinctrl-names. Active high for the
+      Tianma panel, active low for the Samsung Galaxy XCover5 panel.
 
   vddio-supply:
     description: phandle of the regulator that provides the supply voltage
@@ -54,7 +59,17 @@ required:
   - vddpos-supply
   - vddneg-supply
   - reset-gpios
-  - port
+
+allOf:
+  - $ref: panel-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: novatek,nt36672a
+    then:
+      required:
+        - port
 
 unevaluatedProperties: false
 
@@ -84,4 +99,23 @@ examples:
         };
     };
 
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "samsung,xcover5-csot-nt36525", "novatek,nt36525";
+            reg = <0>;
+            vddio-supply = <&vdd_ldo28>;
+            vddpos-supply = <&lcd_vpos>;
+            vddneg-supply = <&lcd_vneg>;
+
+            backlight = <&lcd_backlight>;
+            reset-gpios = <&gpg2 4 GPIO_ACTIVE_LOW>;
+        };
+    };
+
 ...

-- 
2.53.0

