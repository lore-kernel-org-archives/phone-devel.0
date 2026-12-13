Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150914;
	b=i4WcOZXFsSok0obbPqqrslMu/NQzuHCLaTlSEWSwfOzgkjmoew8F+pbgV22mv3ydaJ+x
	 sEPlAnnci60mB3lk62TSVsx2ABWAZKxwGeFfVPgVfnFuWSawX6L5/6ylelWSTVPuY4pBm
	 W1DB8O9825v3XwlB4bDw99Fux43W9/E01fCK6PVSKt+G2RY40q1eAXKPFab/L4JpC86rd
	 ZXVg3wqS/zFjaA583k75eo6uOpbIlkdQOid6fS6/foSR1AYAXjKtq12W2pItpOMalWF7b
	 ajE+XDFAmR/QsoiSBilyRo2JRQiu81gSm+yKwCOFDKzoH3ftEPLinArGqn0K7Hp5nsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150914;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I0OvlOKDKTef+afK8RiCzRf497rAg5hbxDOxQJ9jM2M=;
	b=xm3zj9+R0uqbM5Yz7v1zZiUZ9VvwrLhmtc1MTASmbHWV/oCS7s5760qkVUbMgiti7xuX
	 dF6NFxNwB6EPUXw1oepzqMqMj2IQaDXh2XihSU28edChH1wmHtASZ1iRqN/2LBDWyubVx
	 gASQ96U0bCQkb9p8SeTYMIiRPLzNrb8/T0JfKAMtszwUTGKzbtF1kmKuYx7aER9vUjA22
	 aMEqASHOEukwRgqubPstK7HJYp0U54b7y9OQ37w3gSZWRnyU7vVpqqE5JtK6DXnmav2tI
	 R3JTZrQ2+a/zeH03W5hAJ+kcO8wmjvI6TckJBXYj8icOkJ7A0nY8Vy49BdfirrJoIwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ4r9Sop;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E96F60819C1;
	Sun, 13 Dec 2026 08:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ4r9Sop
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150914;
	b=yKJnq+wAvu3KSHUQ8nsysNgovQ6lIqfOopnoLN5sn0vSi2pLfIm5Z+qT1GaKL86pJLxz
	 qIh6J1vQNrpPphZNviO7nmBu9yeBdR2O/EQ+kUrkDUWM1XFpiL9CfGGupHCNUB7uEkTDn
	 9iPezh5Na7S7lqmplf7p41EHfaSSGiMZyI2XSZvQQ+f0qrON6Xy7yhMlPm6WPqhvvvAJw
	 YR8zvw02UT+Cr18CTeW06gP6hvRCBR5Hf/ThoKdfGAXgwSXPt+czFCcXYRa2O+8AK8fX+
	 TyoNeFmtsdAmhT17Qt5wqIbdpRlFMvdYZxrmaujmM02DAMJLGTCU3pESUhE0b8VR/dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150914;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I0OvlOKDKTef+afK8RiCzRf497rAg5hbxDOxQJ9jM2M=;
	b=zjxc68D3/d+W3eL8wbaEHLQ65PygNfCWXqO24lRdaiviUhv99cDekEiKZPMFDiW3Xa9Z
	 KoNxD2KMAI9NBSkG4NAxVaxAh2WWgYAe2G97izm6/GSPzceG6Ci82zf/jRW7jNqfXcNW8
	 SIyrVi7N4qR8eeOtAzNcOJHqGVJuTqfV2SGFQH+AVVkcfq6vIS0yYp/E9qFIcZBlLfKha
	 lzU53aq48WQJfFAqNk+NULkNcSqL/fV1XCnGNg3Bh1iXQa4RP4dt5T/gCM4SoXHco11iO
	 DFvgrk8O6vL/TjQRBeqQz6K94dk/vwObTcfdE9fa0CG8wr2kCnxuzeEobrMwYBx2/WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 984481F01566;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150914;
	bh=I0OvlOKDKTef+afK8RiCzRf497rAg5hbxDOxQJ9jM2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hJ4r9SopPtXGcqnHk5R/VOc38jWL2SzWV0sOQ206BG3XP0t3dGVFkwlGPQRVBqn/F
	 qRWf8v6qKOm80VVDcosmHK7qevLUBuv1vFnNmgCAfeIL6ttDyUisCPZxxoO4UlVmNn
	 /icPADqkVQKvX1ULBCWPhx+2T76PSUp9wY/KwAhbTk9Qp0wZMGDPFRHqpspjy5dtwV
	 eqOoPLooSxTgQY+wq/bv8Bf+LAXkov60m0JKUGtCJFq950D/PAQiL3Hs9WnKAlQFZW
	 xAiIpoyLgvaMY3H76F5p0LZsvHYEQ7pKbFiydBYOP3OW+uHHl6d4dIfUZrZ40FgPH4
	 BEPuyXxVi34og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29378533EB;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:07 +0530
Subject: [PATCH 2/7] dt-bindings: media: Add the MediaTek MT6983 video
 decoder engines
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
Message-Id: <20261213-aries-vcp-v1-2-29d691be3039@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=2946;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=/0R3K5Qf7ywVJzO9bVHC4TU3RPGk0KR5exdsMJ4ZPXg=;
 b=0LVjGVwr+Dk0dmB6J1veA8HQ4e9loNwRAjVFHAblMvl5Oyc3aLLOzhrqnyWT7xLPOA42ON4KE
 tmOXDGUAf/yC2eKJSlQrDnIRJe5ywBymY4t02uXk739VZ8W4p9mde6o
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The video decoder of the MT6983 (Dimensity 9000) has a latency engine
and a core, programmed by the VCP firmware.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/mediatek,mt6983-vdec.yaml       | 102 +++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml
new file mode 100644
index 000000000000..b421a24b65fd
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt6983-vdec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 video decoder engines
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The video decoder splits decoding between a latency engine and a core.
+  The Video Control Processor firmware programs the engines and the host
+  handles their completion interrupts.
+
+properties:
+  compatible:
+    enum:
+      - mediatek,mt6983-vdec-core
+      - mediatek,mt6983-vdec-lat
+
+  reg:
+    minItems: 1
+    items:
+      - description: Decoder engine miscellaneous registers
+      - description: Latency-to-core racing controller registers
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: misc
+      - const: racing
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 3
+    maxItems: 3
+
+  assigned-clocks:
+    maxItems: 1
+
+  assigned-clock-parents:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  iommus:
+    minItems: 9
+    maxItems: 11
+
+  mediatek,larb:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: SMI local arbiter that supplies the decoder core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - clocks
+  - power-domains
+  - iommus
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-vdec-core
+    then:
+      required:
+        - mediatek,larb
+      properties:
+        reg:
+          maxItems: 1
+        reg-names:
+          maxItems: 1
+        clocks:
+          items:
+            - description: Decoder clock
+            - description: Active decoder clock
+            - description: Core engine clock
+        iommus:
+          minItems: 11
+    else:
+      properties:
+        reg:
+          minItems: 2
+        reg-names:
+          minItems: 2
+        clocks:
+          items:
+            - description: Decoder clock
+            - description: Latency subsystem clock
+            - description: Latency engine clock
+        iommus:
+          maxItems: 9
+
+additionalProperties: false

-- 
2.56.1


