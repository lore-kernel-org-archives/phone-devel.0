Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611996;
	b=IDImfzw8PMk0NYKxwaHD5tWxS5v5PAtMXU4Mr5DCXtG3K8QmKeohfSpXIkpYq1YyUhbd
	 WJ/rzIT58yLT2SP/CV/n5Q46oq6nzGXUCPHhgOGMZaH7PD55z7tt7cSJbEHVBxY7lIDsQ
	 IYQLs9o2s8zpMPrf3e6V37XWhTrqAWsy2XZTALiCfibFv1gPdOMahstiOuDjZxaQt2IDX
	 m635LoW1Y3yTp29bNlWytd32eFYR2zqJ5Zo2f9OrDbBKWSvrwj+WmyMo2geQtY+888Vw6
	 q/CMXa1kLGrjZcsx2+sKWPrtij6QWF8rVVjQW6JCXSvNXjFCfFIaVeL7UXp+bp1X5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
	b=35cOTnilDx1lhRdpZQ7kIuvm+CgZIoJQOo2XZ8UQUjMYNH0VKBM8a6vLW+4IoIUAQqcq
	 eV+CXiv+35L2mqsU3iFMNxry7czGa5hqdroA7obKhioUN/slu0Ts7LEsj65vVw2X6xRQr
	 knC8yN1+XMrxcCjG9QqwVl5dG7qXWkcZlrT+PXOMknErICiyMRH7R/OdrWJjk2KqzdPSY
	 Vv16MncLdtmVdOd6m1YF0zIU52mBHIG2gou+XbKLk9PZhahlq931MHiqJBHCSgx5astxf
	 jMm/EG2pcsCaP4DB6vNcuc7L+NU6aQhldQzNbZzUBcct8rBDqCdAkL8N78hgq+pqj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=v5mkOZhF;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE116606A6BD
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE116606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=v5mkOZhF
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c526cd606f0so332420066b.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611994; x=1798216794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=v5mkOZhFEtGzhzyYSZFEI+pcpPf+oGxej+QTJwyPOXDQaxAa9bMLV3u6WjgOTt1PnL
         0Tc729jVheHlPo5jn+FXN6fQnT2/d0oDo8CB74y/vIDXzoVfGRNlqvemYu7T26qI8waJ
         kMWfDkICdeDizIwB8IvMCsZupwBJ+7DxE3xZ9eXOaZzqH7vh5+EGk7A3hQRZH5wwhVLV
         /9W1YqBPUqEpvrFR37yM2weao2TVw9FiEZ0YnWv3SqTpW6Gohc5LgtjN/s79JZ1zSs7Q
         9kG+m55sZsGoKNlStMjaxXVxbBAXJT095EwEp6SKTalBkRT8sDnZetPf++Lu/G8hNggq
         DWqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611994; x=1798216794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=CBaUI2PTDpHYOPOo/RyxM8ZPEMG082zYswWaqWe99a5Ii3twmz74figk91datVLoy+
         tPpxhRPecJwuT+LLdNyr9sBnI5V+8DvGrxaU6nW1jUFIObMr581Xq66Z4HWx4nvrWfOI
         aWQR7MZSHy14BsTpT50vjs8Zl2LT/HhR97Xzp0NYiWTgwoKyteFxgTCLpd9fpOQX5YFG
         TjITbrjJM1dmru0iYoO7tPaEpdJdcu14y5X8Yzwg/xmn8UAW1cxq6hYVQgpWjx2fCIh/
         PfrWIN8UsRLhLHxfRjlpP075HpSbiButXuNyqCaSGCwnrbROzlshTB6ibEgSHa15+NQ4
         5HnQ==
X-Forwarded-Encrypted: i=1; AL+hErG80B1jNr33wBVFOakc059NoTSMq2kKhCDykW3TqgzJQt93lZexVot3ygpBV+jB+jBqDoZaTAdYTl2u0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8S4k0iX+orXMYrJ88ZdSycO+P/Y0G6pBrnzegK9LrAyLPRSuc
	K4/rYY6uzFPzCOFw+TmSrZDMMy71vTzwHLJLW/mZKrm7UgaD83A7/UeG/Qs3HlxZTt0=
X-Gm-Gg: AZFdTZdDyV/JJcyvI3UrSvjpLlYrcAl+ANlp7Nxq8ED0MP1O/BhNVmCGeILPEyiY/kb
	bFxCeEP+K5USdLgp6F5HjDBuZQJ5lZpn4yGdjOV49H0G9EgGcI/Jc9Vtp/ijBK/83bdYlGr5Zlw
	tCSdUc6Dn6UEplD0Fqs9+O+LEteLM1eAeQZE4m35+3C0z6jNITQuQwAtoyRNC2n4lp4b4Cpjg6z
	NETykrFmonjGmKQOWZHdz3cQOibrgs8kN6+nIPiwXEUbjk6qqJOaP3COSti2YY5gt4x2ehsMz65
	o2fp/qD9EpJwgzQjUqcfd7qq1tkdCqRgP1o/KDNF/AvsiDY0/yCb1TfX9NNPtk3Wm5o4lhG4erP
	1AcVMrpehmjvglc1x6mDgLNmVJDsDm11gXlvlUoLeEse072LARrMEkVNwi2KZ8VNv5J91ttdoq5
	E3HU5XnSkFrJoYSLH4TEpC4OjO5nOD3ZZC7GGvCPaZa2Deu++tsl3RKGIyVAhyLoIAOTHXnnnpX
	uRErnxVqaRHZHWNpCZDpuRGl46aiU+XrCRrMNlMw+jFSBpTTKMQyPQWEfxbX38061rALJlD3VLn
	qqqg6bxYKoLKhWUugZBGqN9EuXxTD3Q49yRlIJug16l+4GoWfpzRWFMwpbvrbmszAbTXQDOSTux
	bfd4ROigF/q57tb6PtzCeekaYljYI
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c56a3525c4cmr431805366b.12.1797611994077;
        Fri, 18 Dec 2026 08:39:54 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:42 +0100
Subject: [PATCH 4/8] dt-bindings: display: bridge: Document Pixelworks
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
Message-Id: <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3412;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=k5q4C5GgfGy3u0XK5u/jvQXRUBTtl7HuIvKZKDvQO0E=;
 b=+rndeqWwyELJtpafv6MUNDW62r3KEEVJUmIvYav4Y7OZvJYaKzLtxKnMw4sUyPUFiNhMFfwf9
 89bR6Eq48h6DVPFytaSBgBRAgWDhoo2R21GgQhLAuey5rXejU1P7lw7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..bb7616943cc0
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
+description: |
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

