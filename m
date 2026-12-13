Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150912;
	b=07aPf7T7HrVB0IXyZlw06r2bWL8ac+WCZl1AoGaptDUN2N5NXUgqiWiNC/N5A7ewGIQL
	 sb2YOuBtTzj1AG/EHS+S7BsVLrYvn0KAzc1RA/GEFudtwQh8apsEmNkmoE87p27USaqm8
	 bJ0jw3i2FXf3ShtHmj1CPQVassPr+ejXTtACA2/AVhbUAYYuGalud7uWN5WNlyU0AhNfZ
	 oaQz+CfefltbHJ/a1FgMgwFVjRLFxFdvHl6rLr7wf9aomQCVgbrDxTcVQh5kYRnl6LplC
	 TnNRSZSpcCSInRw6BkjpAnWHGgeedbbV+O5nS/qILxmnutnbYdfoXNP7ZexxxY+DD3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150912;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3a3A9IzJ4zLBTY7s5/6tfQWX7Qp8sxgbg189A/59q3g=;
	b=ASJcdkorTZehTcjRFDIOJdlD23d6RFZc7InWdCsG/m/BoW7BJD18PPoKVaxrDQQoOsXZ
	 YhIh5glmgGUNjPSF4lGOfrhWoLNvpJTo1NsRBTlvErPNpEnaT4/c8OB8kK0jIWuaxjzrW
	 3pvwxrDvk71mOpOye5n/iVstrGVgwlVBWslURQISQ0o1qP9vFFqVeN5Ry+e1p4u30e+ti
	 izu5sYG7p0MoBVRFswGd+KFh32ettFROKGJtGtSxEBg0hPnsnToBpeaQT5GwN6lYcF9Ql
	 OaA1+MWQui8xA1IHIw5TgiVj+8hw1W6ktHt0TbnWd93GcJonkAcHAuoy9GM/xpcPjFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL1tIFIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDEE6070791;
	Sun, 13 Dec 2026 08:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL1tIFIB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150912;
	b=yHAgiUKslQxSrSEJl3OQNyAshBKKcp50S/B9IREj8BTX1ieU8Xcxr2DeDTPJIlicymFQ
	 TJrAzGYbU3zDhwomfOOaxP0/BP6NkAtEheH/QeQclFJQe0RzPpzBjeQigL5e5SiAKa5ss
	 +XSAuMqxQ/WDx34imjKj+iMiQe0O1kf/pHPofZsxLTWX30lLpEikTfioE3+0+Z8u/7Bin
	 Kn0jRDU2wv/UyLsK5/+BgTjHBLR3ed18Piz2CbXi7wcvBRxIYG960XJ+ZwN6Gmr0uJ6Kf
	 qGnu8FHd8L+9c1H2QNRYywawD2qXUYPuJmbfnwIES/fDZDYpSYBHEZKD/m23VNbIPdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150912;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3a3A9IzJ4zLBTY7s5/6tfQWX7Qp8sxgbg189A/59q3g=;
	b=GCUN/4sUI4uClVlypJalJuo0p9aPxDoZLVpjp5VKXoipgKtZIYlAvgcdVv6oa2Coi1+Z
	 JsoNqG2dzhN1mkxvDke8h02J1k+aseGcV4wWZOik+4SSX5P3sUlvo3KMdi69GfBX7YkW7
	 tTvnMc5grC23FwGhkDiBL4vXPbF5Q+QhVzz5y+jPk3c1P+YpoeXxFamJoMr6/v0Sfqr2p
	 ssdW1o5SrI5gbfSiWKVuxsZsk4GX2IQyU+DUgPnWJzdzMY5PWCc/QWCXaglIaeeM3YfPp
	 Auc9DaIdbKVPhaiqKrRJAKoC7bP7WGXG99lzJ5f5vTMhfxKHQgI86dJ2c6Vn1tiDK9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC65C1F01571;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150912;
	bh=3a3A9IzJ4zLBTY7s5/6tfQWX7Qp8sxgbg189A/59q3g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UL1tIFIBKbPRfks6OAbmpi4uG02jBJ4saFIzz6BYr/B5CQIb9y7rpC6+OdSqW69M5
	 UTDz9BGR9Xlo692GY+cZVilVsVw7GeiHiyhCDW1Kpi+GzYYYjfYYAckIQ1X1Inn7lq
	 YGhNaMp0pRvKv1hyEAboALRmuidTSqUWoBiV4OrLkwFvfk8Xfdbj3lsVsm0Z1pyiK0
	 nmGYOs7QIbHzrmjawbONY3oHU+lcSh6SBBh6BwFQ1SObGc1IHBkPua/qslpWujAvCQ
	 tA1lwV/BKkHLtIJOfeAn4zf2v94BnSPeAcXG8so5dtrsb2CCqF9pFT06VoYNNjJBK3
	 vdxbTLUiAbkMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AD18533F2;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:08 +0530
Subject: [PATCH 3/7] dt-bindings: media: Add the MediaTek MT6983 video
 encoder engines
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
Message-Id: <20261213-aries-vcp-v1-3-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
In-Reply-To: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=2431;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=f1juIV4BZDcPVWWKF5UPqjJ9lvQlp9pOvfzexRYPJr4=;
 b=53VhKjKWA9bSybPWE7zVixoCmo1wzHeCP9K8Gkls9IB70v9KLQtnexDt54bpNBCGKq+ergrtI
 saRMMeD0QAIBcVYasfKb1dwibJGJx7MWI0UqRaoLPyzriBe7gzjPJUv
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has a video encoder engine in each VENC
subsystem, programmed by the VCP firmware.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/mediatek,mt6983-venc.yaml       | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml
new file mode 100644
index 000000000000..f7922f67e82e
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml
@@ -0,0 +1,74 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt6983-venc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 video encoder engines
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The MT6983 has two video encoder engines, one in each VENC subsystem.
+  The Video Companion Processor firmware programs them, and the host
+  powers them and handles their completion interrupts.
+
+properties:
+  compatible:
+    const: mediatek,mt6983-venc-engine
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Encoder engine clock
+      - description: Bus bridge clock
+      - description: Bus bridge SRAM clock
+
+  clock-names:
+    items:
+      - const: venc
+      - const: gals
+      - const: gals-sram
+
+  power-domains:
+    maxItems: 1
+
+  iommus:
+    minItems: 1
+    maxItems: 32
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - iommus
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        video-codec@17020000 {
+            compatible = "mediatek,mt6983-venc-engine";
+            reg = <0 0x17020000 0 0x6000>;
+            interrupts = <GIC_SPI 450 IRQ_TYPE_LEVEL_HIGH 0>;
+            clocks = <&vencsys0 0>, <&vencsys0 1>, <&vencsys0 2>;
+            clock-names = "venc", "gals", "gals-sram";
+            power-domains = <&spm 16>;
+            iommus = <&disp_iommu 224>, <&disp_iommu 225>;
+        };
+    };

-- 
2.56.1


