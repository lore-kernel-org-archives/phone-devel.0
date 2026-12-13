Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150832;
	b=TY3m5jpov3Km64NZdrW8sQnE3HSUMOfoYbBuUZqcSC6KApTG81+fPBBK/GRHgQVWuzwA
	 36MjHRPnrspkMld2C9hz7O99x1ZWq0T3ppTPJOmQrEsyMRg2ohgAAv7hvvUdRmturz11C
	 6LKaPcSNUvQJIFcfdJrSbppcR/kh7cGi/H51rKmgEnvP9LIceCCWwTHbgQ0jnnXrdsfTZ
	 nwOVCxJ68OgiQ+Ip1iqGapBvlIdjtfrX12S90Wj32+/ut1gac5wGaa59vN1ELohbUPfkn
	 Kna36dxTu9MtnpGaXeXQv8MNHM+Cwh+6GcKOykvdvrpFHN40HilMhwciO44Mi5Dj6cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dgJ9XcfVxTZirmat0L4+XfViUsfznVOB3EDhkUGZMEA=;
	b=HH6nUkDsmXPgmjQehTD61TnmjQnVoAXb76I1xVcrz+IQ2ZlU7LCtHKWvdFRDqcqVEEWf
	 NSzkiV7ghRR3BrnOz2GRvn1SyqYHH8VJkWFCMqHTTi/3Q0ilCGIXykTk2+KOH9vE+6340
	 42Tq1/r94+aBqVK2HtVbZngprfWeaZNrckJm4Onjq/UkaivjeDnNLgk1fLREwFOQkBT9F
	 fs2yFSeQweHE+gDp6cw9D+L7FlQPUpQjpUIogEJbqLl3/Jg0UvzwUFl2uEvHh/TMIg7Vo
	 aOfd08clfPrutpaF0nUdweUg9HJZJ2tzGc7NCn8sV871LVdesDrBLXU8EIgrvTsZtdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ702zSi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704026070BCF;
	Sun, 13 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ702zSi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150832;
	b=CudHNj2KLs+L8cvtWLPNAQaLHrPCKmfkw1MMf7aFjOS4QQMqalL3UCvtFxp9KhUFMNy+
	 ab650A+Bs78igp3EP2dSjwmZqcTszVwFeek8aafUBEgcuqJacon4MD36OD8AQpYVfvtJp
	 W/kdENIG6NuEJPTtV2kuSI81PFwDsbkuHBtUi80xExvOJ/gZ2ZMYSg2R456b2gS0I0xJ/
	 AvEdTsRXqEGZ1z4Qrzz3kfvUv6iBvmPApYkkYFRuwZ/V8fTXMSxdL9uDxu5Hc5cxpYUFh
	 f0QXJTbw33bik48SrVmiYby54py+v40L+FhgtldJEgJ8LR1/bDnxNNAXkppRBClppiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dgJ9XcfVxTZirmat0L4+XfViUsfznVOB3EDhkUGZMEA=;
	b=DFxxz+RlrZTmnmDPlCjMTMUTnd9/QV0R9rxD7rPbYT4PAVmrORbj98Oo07A7U4EEIKoK
	 sRIgqXL5rMO9aNwU5TcwTQ3yhXJy94ARvuH+LrJHu8U2trbM4wSbexicWxFjMBXl9hU+W
	 4K9AtOKDyPfR/eQokYvYH1AYPtYVbIMqQWw99iC+UJrAU2PkRDQPAaCZid37PevGQS9xZ
	 8kw9nDsB+oBY1C4qc9nQhWd1uswkGWxyhyFqb/facsLz1jTxGSj0+FZrAMIDxBSRwJrMv
	 1xa+tLD8624AYiGEWpJGihAgpHHv7HgQzg5Zm2fePrO4FjYgAS0kqtjYzeQCfzruiAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33EFF1F01569;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150831;
	bh=dgJ9XcfVxTZirmat0L4+XfViUsfznVOB3EDhkUGZMEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OQ702zSijrKMK3eCVtGkyTgOw40m04VaDB9ui4GkdLbKa02oGz72YsiHpYDxZ33kt
	 QtlHMsKo8LTiYINImHnKn2DsTm4ujCUNq83OFKHOshsh6D953YSpOSfI2dc6zWcGCT
	 68gIc7w4JuUXk9TeKG+Yxz9lSzR+ciMjmbWmM3MRChTc17eUJ1WaH/QswkyinreMeR
	 /xq/sGVoA/il701nn0SxmtBFV4LE8LgWR/Rdydpz8dTFwU8lJA43NmlSSyOUOwmWkH
	 8J/F+qvp1NrYyRShvG5LWA32o3G3QYuLhdbLLJr0RpE2NkUURVQ2MCVnXfz255KOpX
	 rVGM0XsmXH08w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6179532ED;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:50 +0530
Subject: [PATCH 2/3] dt-bindings: spmi: mtk,spmi-mtk-pmif: Add MT6983 and
 the RCS interrupt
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
Message-Id: <20261213-aries-spmi-v1-2-1a034162f18d@yahoo.com>
References: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
In-Reply-To: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=1926;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=YIQGJ/5ZWAYevEtXZJ+GfmKwLOGKv1ZcFHX+o4GHJJ8=;
 b=P1x5Tl+1ZmR99ihT0dDGqcLuCOVGaPlsAiLHn0PXCZmmL/vnaZyMG6v8Rphr1oBtULuVL0TEk
 9ATC5qBEMvFCChweDr6SMu3vpPNQylaTS2LE+64ZAieYmj1vSt7PUvg
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 has a SPMI 2.0 controller compatible with the MT8195 one for
its register layout, with in addition the Request Capable Slave (RCS)
interrupt that the driver already supports: the slaves signal their
interrupts through it, and the controller acts as an interrupt
controller for them, with three cells (SID, interrupt number of the
slave and sense type).

Document the compatible, the RCS interrupt and the interrupt controller
properties, and require them on MT6983.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/spmi/mtk,spmi-mtk-pmif.yaml           | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml b/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml
index dc61d88008a9..8f61a3b7cd26 100644
--- a/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml
+++ b/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml
@@ -21,6 +21,7 @@ properties:
     oneOf:
       - enum:
           - mediatek,mt6873-spmi
+          - mediatek,mt6983-spmi
           - mediatek,mt8195-spmi
       - items:
           - enum:
@@ -37,6 +38,19 @@ properties:
       - const: pmif
       - const: spmimst
 
+  interrupts:
+    maxItems: 1
+    description: Remote Control Slave (RCS) interrupt, only on SPMI 2.x controllers
+
+  interrupt-names:
+    items:
+      - const: rcs
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 3
+
   clocks:
     minItems: 3
     maxItems: 3
@@ -60,6 +74,18 @@ required:
   - clocks
   - clock-names
 
+if:
+  properties:
+    compatible:
+      contains:
+        const: mediatek,mt6983-spmi
+then:
+  required:
+    - interrupts
+    - interrupt-names
+    - interrupt-controller
+    - '#interrupt-cells'
+
 unevaluatedProperties: false
 
 examples:

-- 
2.56.1


