Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150831;
	b=wmfA3gKoaY/rolnNckeIX31rLxpkYEz7+v0Y/n7cs9hIN5YYEsXkOJS/FlLdm+8bglrI
	 HBhOsvaTpzuPhdEep8abpXzjKy/zra3t/sxf6cluCm5DRjUX7ZmY5xmoEqJLTHIOCVC1z
	 k3bRDVY0iev9OW0NJrrMamsnobGDO3VqfuCZNf+bMsDp5FhnoDU6yI+r1Z/ZbWt3hSLbI
	 LHYKryQRpG5+mW/Lf0IzrdxzWwr/w8dtJuFiS5eF/hjZC531SblX6XHFer/Z1MgSjVDKj
	 fznSzU9pgOeIJEo5xAIHGmKXRo2tn4gI+FYdP/p/FeRUVL+oW9KaTk2Cffj9B1SUFlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150831;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PZLx3EGEJLJW4bdp+37ZScupmhrWypM10mP+bOaWfOs=;
	b=VyVLPU21RCjKzc+RZF/mcmd6k09Ci3iSX8VcGNtQCobN5rkLfMHNZw0DXNTfN5yJVQ0F
	 nfLXGfMfoaQ64DiBaZOIdM2RSw8bMQ7fl231TgQjXShFtSFYutlSzwoXVNWDbn5w9QLnM
	 jVq7Imj24dHfp9W3mUBmle6z7ksuhSMwAbdLj+ZzjQ2ElZ6QrrDg3RYvh+/EWhD9GBs+o
	 ZGSOPhGRM92w0L1O/4835rXGkNa4o5TfWhuLVarjon/0RokOSaVqdrnHehjqhLLef3pwT
	 1nsh2gG/9GWXJ99uDaM1DtjP21nhlKd73ssBtuiWI7oUEv9z7R0wQ1TsPl82Xq7njDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4YgaehT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E3606E43A;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4YgaehT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150831;
	b=k4rnwVA9hvgwcE0ZpCR+KYZnR8o2QGeTaOwFNZGeCGLhn/xTF7zRqTYUj+J4+3DaeRKD
	 Q35vaL9Ve2m61hKtF6s6wRlxxjpQ0wPSy/U+LnsT+bSwcOKwy/iY8dAxej10d8p58svEl
	 0MAx9wyRNiY0U3E74eghikX5CoFJ188i1HBQudqUFN1Mb/3O6oEJ0FRL4jfDLE3fP45gU
	 8nBgaOxxCH9Q5r0yx9eAby1LdS+q5Al9w9yeTn7Eovwyn3+QHCQHGvhAJMO6KlUbFx+H/
	 XGPnFZcFIkpWd68/j7K4uasquys5nklcXaYxpYqHEsOB30zZdHA34pkiN2MmCXbah3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150831;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PZLx3EGEJLJW4bdp+37ZScupmhrWypM10mP+bOaWfOs=;
	b=jSGDxa/I+uYTfav5nqQi54tQ11+GE98ZeUyO6nkNmx3+2jGjEaOPMLrGDGy4nqvQ/3nA
	 MdbBVVwR8BbBw2Z1Vk/Hq+Fcrjlw3Uw74wIn+ZO3M8t9Ph/dLkRKUX0H/hhtDBgLarMcf
	 KKWQjK7lM36qL7BO+JHsHR6g/0JS7TVMddi1zzYRgER0nJMuXhThPRv1k/qb+Iewcjhr9
	 9ReKAPSJxXr4eP8tLbt9g/gRH6vtpHt1SnoW6mlnUOa8PJDdpRv23EPj6RB+6O46q0Z+F
	 eMSEJGwqePjAT8r2gKWscCYRK1OEFShOjxeoZIvJgy7h2nO9RhRhlxyrjWYp6OkSRMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 030DF1F01562;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150831;
	bh=PZLx3EGEJLJW4bdp+37ZScupmhrWypM10mP+bOaWfOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y4YgaehTQGApSZBXFKqLU/tRdNZh9nW9R23UooLtjv4KUCPmJV/RnKMfi4ZcY0ohw
	 rIpkkkswY2TE/ZEXvir3U5PdEm0qCaPKZeKHHTl92F6dBz4PX5xE0usVjATH+vKJRo
	 YmPvloOLc8B0Xl99IdP4Vq0ajrNL/W9IVxGVk3eherwf1HN4Fx0QGxuVEjGypFKnPT
	 tQVawuNjFYRMhw7wlkYPKPpjM3RakcLQZwanIL8mwylcRrFJXc7rpyEk6vk++1UE9N
	 H4fa7Gyt/xfhXgJc5I6sLdnU9kb89fvheAhDcWktmoKxTklc2tDPIhVBKB/z2GGPke
	 Ug8dgT0bwpIMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84BE4532F1;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:49 +0530
Subject: [PATCH 1/3] spmi: mtk-pmif: Scan all RCS interrupt status
 registers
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
Message-Id: <20261213-aries-spmi-v1-1-1a034162f18d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=2532;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=9gSYgvejoh32DHAHPIh1eHTD+RGsbnWWiHE+FbNHoKo=;
 b=UZKQKtp3Dg2rVcG94QFYOS8XUSqg6BRcaL86/N7RjV2oG/eJytzT2C/hF79wF2tNTlw9QF1n+
 PFHJigPbu2uAUcnEj+1+RGKFLvoTg+McupsyBfZZRSEFpAyPzeYjfQv
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The RCS interrupt handler only scans the SPMI_SLV_x_EINT registers
between irq_min_sid / 4 and irq_max_sid / 4. These limits are only
updated when an interrupt of a slave is translated, i.e. when a consumer
maps it, so until then only the first register is scanned.

A slave whose RCS interrupt is pending before its driver mapped one
(for example because the bootloader left it pending), or a slave that
has no driver at all, is then never seen by the handler. Its bank is
never acknowledged, and as the RCS interrupt is level triggered it is
raised again as soon as the handler returns IRQ_NONE, until the
spurious interrupt detector disables it.

The handler already acknowledges the banks of the slaves that have no
mapped or enabled interrupt: scan all four status registers so that it
gets to see them, and drop irq_min_sid and irq_max_sid.

Fixes: ab1b3469fc28 ("spmi: mtk-pmif: Implement Request Capable Slave (RCS) interrupt")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 36329eec2bdd..067dd468f8b5 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -63,8 +63,6 @@ struct pmif_bus {
 	int irq;
 	struct clk_bulk_data clks[PMIF_MAX_CLKS];
 	size_t nclks;
-	u8 irq_min_sid;
-	u8 irq_max_sid;
 	u16 irq_en;
 	raw_spinlock_t	lock;
 };
@@ -495,17 +493,10 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
 {
 	struct pmif_bus *pbus = data;
 	struct pmif *arb = to_mtk_pmif(pbus->ctrl);
-	u8 regidx_min, regidx_max;
 	bool irq_handled = false;
 	unsigned int i;
 
-	regidx_min = pbus->irq_min_sid / 4;
-	regidx_min += SPMI_SLV_3_0_EINT;
-
-	regidx_max = pbus->irq_max_sid / 4;
-	regidx_max += SPMI_SLV_3_0_EINT;
-
-	for (i = regidx_min; i <= regidx_max; i++) {
+	for (i = SPMI_SLV_3_0_EINT; i <= SPMI_SLV_F_C_EINT; i++) {
 		u32 val = mtk_spmi_readl(arb, pbus, i);
 
 		while (val) {
@@ -601,12 +592,6 @@ static int mtk_spmi_rcs_irq_translate(struct irq_domain *d, struct irq_fwspec *f
 	*out_hwirq = intspec[0];
 	*out_type = intspec[2] & IRQ_TYPE_SENSE_MASK;
 
-	if (pbus->irq_min_sid > intspec[0])
-		pbus->irq_min_sid = intspec[0];
-
-	if (pbus->irq_max_sid < intspec[0])
-		pbus->irq_max_sid = intspec[0];
-
 	dev_dbg(dev, "Found SPMI IRQ %u (map: 0x%lx)\n", intspec[0], *out_hwirq);
 
 	return 0;

-- 
2.56.1


