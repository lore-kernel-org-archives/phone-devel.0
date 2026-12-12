Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797105861;
	b=mr/ECDuJ+paBZqKQZ9yofKct+33PWEKUN1CgEbZimhxD4640iuubx5eLEIXZiaKG95tc
	 EqWhq4z6wZPuzzrG2ubP5Zpy1TQZo7XnYm29lXrTQbEUAtgo+BkeeSAeUImFT1JQskeVr
	 ZyoneYn/b6dKfdUhaZc6vB1SbTqQL68VCbTP+ECKBXF36sT1dbhaQgF/A6Xo0U40nCQBv
	 +QP1OgdRt/L7S1ZpLb+hB5sQN6VaL6/XaW+Eb/golOqC+txWcp6wx9v1Br8jJZccILMbU
	 8m1ZwUgOYXOwP9EDNvCsiR/Jw/iuPf/KAGFuC7Ry+G8dygfiMzF88y60cIV/p2wtLOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105861;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8AfN0DWl65diTGRqYizP98BGKkNI9TICJ4Y+pDYjEdQ=;
	b=icN9e0CDfSkEa1oA6VtrlJ8jo6Xyd+LQ+bFTZoy8wrVvPp7Pi8NvNaAfnreQrVBeUJvh
	 clZoyq8Pquq2F38x6p7eNuzAy0L6ZSL8Kj5EI4dCoyFXowQujrD2pRgRkL8eWetXWz6qS
	 XAbe5Td5F/GZbNzH4IlwXOlO87I/c1Ld/rhAFnItkJJkSz+XOWQAIJu2GrRkM/pYwcMep
	 f6wHjKzxOdTJ4maRv96cp4oAPE/NhuHmDE5wah41r6cMf2Wjr+xvcBT+BF2Pv4lGshrMU
	 dxXCdOnVNsxGWvk7NK78Uupj56EmdX6kyJ2ePBWJNnQVtT6sq56L4eZKmVkRPmcca+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoXfqs4H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5932606A31D;
	Sat, 12 Dec 2026 20:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoXfqs4H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797105860;
	b=LRB0Usq/YY7Dcd7zsBXgvJ8Mp8YBac56uPGyvkdDE51S16cEosOctD5n8E2Tx58aq7ND
	 o6HbY4Ix0sdcYEkveFIKRLdBL/dHYrl7fxVV8EAwiYCPpXDa/s02QkaKIPX6WOaxyo9YG
	 wDqruqSZXKL0v5XF+OBNYMogOUyEDdhhJdggwryWF4bbVZa/Oh43Jw1jid9JiYC9liSDx
	 QbXOWjPft+GwdazgtxMOAte4Q0bKN+nuVxlLwSPkqYoKDOz2tj0wUAeUKX5yI1N56oEA8
	 XWczTXSH0FvQ0hvCRVYosEIspOfHOKTUsmkGoVpfN2lHCM8d06CHMwhCAKNFmAOqlEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797105860;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8AfN0DWl65diTGRqYizP98BGKkNI9TICJ4Y+pDYjEdQ=;
	b=uq+zVsGOlky4eGbxBQuW6LwBWD8/4LdyVWRufVWdPnPf52sEcTka7Aiz7vvcyMi0AkAh
	 RvQ9gY8V7atYPTj++jrHOHCh8nGA3N23Hup51whgD22Yg1wZsviZO00cX27bNSXiysErr
	 fKnP4DUBgK6WlALL5ssPhkqjxJdImynW5RGre1ERsebgXfrm9fm1WxmccMWx/KqPsk1xb
	 VoEVE8Oct5nXLkhpeGHI8ks93CL+nXvAQLIDIUS/Ro+a6uAlSYPz+A5/TlCG5eUxnB9yc
	 c1eframwpJlt4Eo6GIgHCJPbfCDsGfgr9N593i51Vo6BD8Z7BW8Lhpn8pi2TQQjz6bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E4F51F01562;
	Sat, 12 Dec 2026 20:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105860;
	bh=8AfN0DWl65diTGRqYizP98BGKkNI9TICJ4Y+pDYjEdQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OoXfqs4HwPOpCv41GnU3EYzqYV1sq4jB7kyV/01TyYytAC5YhxcSAQP2272uXFsPp
	 XKFe+CGfvuXurOFX3CrbTErY/EWhgh8NkqlCqDsibt6H0KF42nve64Tri/wEE93eXB
	 eQBBXOmA7xlSiGvrHx5dCmQwA78Jqafq0reeKB6CLYC2TAXLSQHZl7qTQ8nMPh0x8D
	 CEVJ48cXAIvgSdCu8Wk4e2RnWk8LTn/mpXYxwN1iHBk5lWyxdTCkm3+EZ6l4dLMjWa
	 zJLHo18c2Dh6KPjOX9MG7wuiNemm0Gf6tddkUctnm6V9Pqt7CpWhP8rz8F20EgIp09
	 2/QQ2KIvtw1oA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B290A53055;
	Sat, 12 Dec 2026 20:04:19 +0000 (UTC)
From: Vasiliy Doylov via B4 Relay <devnull+neko.altlinux.org@kernel.org>
Date: Sat, 12 Dec 2026 23:04:06 +0300
Subject: [PATCH 1/2] dt-bindings: media: i2c: Add ON Semiconductor LC89821x
 VCM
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
Message-Id: <20261212-lc89821x-v1-1-6cf5f1e1f5e0@altlinux.org>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
In-Reply-To: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
To: Frieder Hannenheim <git@fhannenheim.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, Vasiliy Doylov <neko@altlinux.org>, 
 Vasiliy Doylov <nekocwd@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3090; i=neko@altlinux.org;
 h=from:subject:message-id;
 bh=ts8F5PzNetzvfS5QZste+awUOuwWQK7UvYNT+yPVB/U=;
 b=owEBiQJ2/ZANAwAIARqnoh2z/c/oAcsmYgBrHajC9CiOh9OiyL/NJHZGx4rCURejMxXQis1sE
 XtrKoebAWWJAk8EAAEIADkWIQSoUhUyqEiYsiHywZ4ap6Ids/3P6AUCax2owhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQGqeiHbP9z+iiXg//aq0h1HIcvnsJ5lfOtbkz8jha0hTVU0h
 EQcmBN9XPckVRa+rEV0I+FIbKMLbJNxf/BVibK+AHv+IJ8I7yPhbQrGJJdRet2SE5MU6n6OWxeo
 Py6lm6IqzPUSIQ1QY12vdbgk2Y9ZudBSlq82kPFcnLfy1x5qs3scPk3xd7xbknm3KtH/eZ9TYlk
 CJdLbh1pIgus73B4hQnWjcrtanWXkV6AVbITFZrpuBZSK+Dx02xKtrba/rBeb7FzDyC37Sj3Tst
 zOdTnSjNQGKnsMUwt0DciFqbCbTZ8rZy0eijFHy8s5B3qhE3Kr6QciiaTUnxfpN0ernYHKnlGYP
 gi51JZpeB8nnrIjpI7MY9SMce+Vo7zPed/fmHvD3bqFNKIPzy03vYzED4PCHp1w5lCmGUzPp3Hl
 qBqA+hGDrP6McWbRlJP52jlJsZLyljnGNHUttgsimkQPKiQYx32P7meRTSDrBdx61Fy9iTJGzY9
 9sXIjlwmaBhz7rT5nA1uYZTVK9DPpf5uEHU/06sb7nKrEzkY14qEMgmIvpq5kmlPg+aCPrdxpsW
 WLPRRnSoTzsfM/9nwvJhyCdxTVSDGfxTbdxtB0JU+lybx8qMUOTYHhF8UVl+hk9HD3I681dMWLK
 FhQug4ZPOtyUY1G5tImat5QB0Tv9B7f0G604YRoWCj1PgYRWcmh8=
X-Developer-Key: i=neko@altlinux.org; a=openpgp;
 fpr=A8521532A84898B221F2C19E1AA7A21DB3FDCFE8
X-Endpoint-Received: by B4 Relay for neko@altlinux.org/default with
 auth_id=966
X-Original-From: Vasiliy Doylov <neko@altlinux.org>
Reply-To: neko@altlinux.org
Content-Transfer-Encoding: 7bit

From: Vasiliy Doylov <neko@altlinux.org>

Add devicetree bindings for the ON Semiconductor LC898217XC and
LC898219XI closed-loop autofocus voice coil motor controllers.

Signed-off-by: Vasiliy Doylov <nekocwd@mainlining.org>
Co-developed-by: Frieder Hannenheim <git@fhannenheim.net>
Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../bindings/media/i2c/onnn,lc898217xc.yaml        | 59 ++++++++++++++++++++++
 MAINTAINERS                                        |  7 +++
 2 files changed, 66 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
new file mode 100644
index 0000000000000..2508f88313bc3
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
@@ -0,0 +1,59 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2025 Vasiliy Doylov <nekocwd@mainlining.org>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/onnn,lc898217xc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ON Semiconductor LC89821x Voice Coil Motor (VCM) Lens
+
+maintainers:
+  - Vasiliy Doylov <nekocwd@mainlining.org>
+  - Frieder Hannenheim <git@fhannenheim.net>
+
+description: |
+  The ON Semiconductor LC898217XC and LC898219XI are closed-loop autofocus
+  voice coil motor (VCM) controllers for camera modules, controlled via an
+  I2C-compatible 2-wire serial interface at clock rates up to 1 MHz.
+
+  Both devices integrate Hall-effect position feedback, an A/D converter,
+  offset and bias D/A converters, a 128-byte calibration EEPROM, and a
+  constant-current coil driver (10-bit 110 mA on LC898217XC, 140 mA with
+  an integrated Hall element and temperature sensor on LC898219XI).
+
+properties:
+  compatible:
+    enum:
+      - onnn,lc898217xc
+      - onnn,lc898219xi
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description:
+      Regulator providing the VDD supply (2.6 V to 3.3 V) for the controller
+      and voice coil driver.
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-lens@74 {
+            compatible = "onnn,lc898217xc";
+            reg = <0x74>;
+
+            vdd-supply = <&mt6358_vcamio_reg>;
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5b..e9ec19b8c49d1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21321,6 +21321,13 @@ S:	Supported
 W:	http://www.onsemi.com
 F:	drivers/net/phy/ncn*
 
+ONSEMI LC89821X LENS VOICE COIL DRIVER
+M:	Vasiliy Doylov <nekocwd@mainlining.org>
+M:	Frieder Hannenheim <git@fhannenheim.net>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/onnn,lc898217xc.yaml
+
 OP-TEE DRIVER
 M:	Jens Wiklander <jenswi@kernel.org>
 L:	op-tee@lists.trustedfirmware.org (moderated for non-subscribers)

-- 
2.50.1


