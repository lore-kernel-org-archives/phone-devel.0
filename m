Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102303;
	b=qdxGi3ArR8jtdNlQnsuvgiHy3SX7ALpDl2dzCFoiQ5uhrlHuaW3CcedpVwqx7937pjc6
	 fUQTsoGpuOwJr6x8Pq6vKpPXuGtIe6f5BSRivWYWINkMh6IWKZ03o5dCDmCIHxofnx5F7
	 tpYLtewIgeBtWYi957QMMQg25nPU49jAThL+kILtljzxuu6Ua4g4nRsSG4bI0VQ/QQYKb
	 ZPZC9Adi4WeroRA4oJyCxrK5AbixE716l5Tb/EgSQQs1Z0o/7JjsNuCTDpS4gRZswAIDF
	 7mLJn4MWN44Stdses7+nQXMHSYCVqcJcAewMVSA2Jw2nUYz2QvlGDwkZ+IQXZNy4ZxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102303;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CzUHoPto054tPHZJ4uxoUSVUZ0rOd+66YW2iJUj6wXQ=;
	b=UXV2kU6WHKY99SafCNqbvF4e1x4z5dFyiw0uQyjMr0BH6XC01HXDZP5wR0ouV8deFOp6
	 SlZ+Wjd7E1ScO7wcKKaxS3V6AeLJcdmDQ7rWsalFjZggmvm3/nPqC9cMIHmdITZukdwUG
	 d4qGulzvgzQA5+XGQfTB8QeV9FT22Pt6EKR/DnmcxRjrAEURHrXM7KMUS5+kfqzhAYxlS
	 DNsBf3bE8trq74SuDOwxvqMK9RFt3fJL8PoLw/ZLIblCbn1qts/DBjZPu5FdVFdI6iLZM
	 at/hmMF+fNNut7XbV5SWBuCaHq/h6puuu+6raxNbNJ0fr62tRda009ua+lAoQWWy3gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RloZYlYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221D2606A31A;
	Sat, 12 Dec 2026 19:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RloZYlYw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797102303;
	b=CKVCABYSoWP8uFVGzm0ZB0efloolJhWn6z5W2AGbAAnj/4zK733HLLpG+2B1kbWZDFHJ
	 GED5VUBlVl8/QVCdLgKcYd+td0Zol9G/ofsfXgHrw1gZeGHHHFd0Yi14w/wN7Z20jcTR9
	 bRjQGxyFqPYl+7fhHp5nnBG+MuDtx5ETqiab8m6SoaJuWmQ0LQQ4RrwFkBO4sTmF4AiSS
	 3QEdUVtTxgg9LAyvjlgdrDkyvOvlc1Gvhhe6dycB+jCxodfBapKMuWow5tzse4V9J60t+
	 55znX8TK3ZNJeeR651xpISY3GHxKV+/pkwqKM+PoX5feT87OxAxEu4fKXYHombN1MZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797102303;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CzUHoPto054tPHZJ4uxoUSVUZ0rOd+66YW2iJUj6wXQ=;
	b=Mim2n9O3HjMWrR8U759V8xDchRQ/QbFHv3uOSy2awsOl0iIgJyUyyX2I7Qo+rE/+ZiVV
	 8V7jAncGC5/o4D8qedW69AWXBOpKqE0F3rldmc/SYzwUXJBypQCcFIfuBEPkU8uWN+it4
	 TipdY+r9/12DRntv5valrpe1w/BtdYLocgC/eYdgngqvnfUWhTjScPGk7F580BBwD0xTA
	 1naYrQ9/XrKpkUBdCppWQ9jMsdMZWnkr+5fsuZdbRLSHyMY4o4jBg1fLjEYOVX/jeThcb
	 HP0CnD2Cd0dBPp7zEJ/2Wicrs2gTj9Cix1Kxoo6nHpLTfCqnvHA7SP9GYo8MfYgAJtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DDF01F00936;
	Sat, 12 Dec 2026 19:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797102302;
	bh=CzUHoPto054tPHZJ4uxoUSVUZ0rOd+66YW2iJUj6wXQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RloZYlYw6q4kb2XJEYK6BljvF7rCgPAS10Y8StqQLEgt67jxrUrOcyUOsDAgSJO/s
	 sdAeBR8uPZaYsaGe52seict5VKsfOSX5yOeycXCe3DpB2FeRtBeJb5lBBUIYf0ElGJ
	 ZHYZgU6h2OHQAAIJv4zEBEvn1nJ/iLZcezFYOqomVM9QlToNipJhXUPvw9kemGbT9z
	 exma0GEmbzFYEzxzCMQ6aYckDKw0UJdh0pkWNlYRqWLP22SHnNW89I5ZcqQSSBxSVw
	 DrG/M0plcfUqAlkRxmZf5oN+uRYTujFZIIgfor+SB9v0ciTVPzgx/ZSeey0hBTnXEq
	 Pd8VMQe07AxvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EFBB53025;
	Sat, 12 Dec 2026 19:05:01 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 00:35:01 +0530
Subject: [PATCH] spmi: mtk-pmif: Acknowledge RCS interrupts after their
 nested handler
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
Message-Id: <20261213-aries-spmi-rcs-ack-v1-1-33323d404e0b@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3igtxM3aLkYt3E5GwgNjS0NDQ0sUwyTVMCaiwoSk3LrAA
 bGh0L4ReXJmWlJpeATFKqrQUAVKtSpHYAAAA=
X-Change-ID: 20261213-aries-spmi-rcs-ack-ac1191149b5f
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797102300; l=3455;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=CGNEyS5XotlfOZsBnOXYeix6Vxee5WvNSAVSD6RuiY0=;
 b=R/bKe5WrrmwMZaqYfCE1umAUTRmk2/9GQz3kQ2Ve4rFsjYm6iIopyBo8B6fA8ICueEq/Vo9gK
 cys+pveZ85dBWhIo4sS2KERLSJx+3LRARDx2Ihj/FS/iM162EH3jjJA
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Since the RCS interrupt was converted to a threaded handler dispatching
to nested interrupts, the child interrupts are handled by
handle_nested_irq(), which only runs the action of the child interrupt:
it does not go through the irq_chip flow, so .irq_eoi() is never called.

That callback was what cleared the bank of the SID in the
SPMI_SLV_x_EINT registers. The bank now stays set after the device
driver has handled and cleared its own interrupt, and as the RCS
interrupt is level triggered, it fires again immediately and forever.
On the OnePlus Pad (MT6983), the interrupt of the MT6363 PMIC fired
100000 times in the first four seconds of boot, until the spurious
interrupt detector disabled it, taking the power key down with it.

Acknowledge the bank in the thread handler once the nested handler has
returned, and drop the now unused .irq_eoi() callback.

Fixes: b05a50e2bd26 ("spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Tested on the OnePlus Pad (MT6983, MT6363 + MT6373 + MT6685 on the SPMI
bus) on next-20261211, with the MediaTek SPMI PMIC MFD driver (v12) on
top, converted to request its RCS interrupt as a threaded nested one: with
this patch, the PMIC interrupts (power key, RTC alarm) work, including as
wakeup sources from s2idle, and the storm is gone.

I used an LLM-based coding assistant to help debug this and write the
patch; I reviewed and tested it on hardware.
---
 drivers/spmi/spmi-mtk-pmif.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 36329eec2bdd..7e22a44dd092 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -529,6 +529,13 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
 			}
 
 			handle_nested_irq(virq);
+
+			/*
+			 * Nested handlers bypass the irq_chip flow, so there is no
+			 * .irq_eoi for them: acknowledge the bank here, after
+			 * the device driver acknowledged its own interrupt.
+			 */
+			mtk_spmi_writel(arb, pbus, bank_mask, i);
 			irq_handled = true;
 		}
 	}
@@ -536,20 +543,6 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
 	return irq_handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
-static void mtk_spmi_rcs_irq_eoi(struct irq_data *d)
-{
-	struct pmif_bus *pbus = irq_data_get_irq_chip_data(d);
-	struct pmif *arb = to_mtk_pmif(pbus->ctrl);
-	irq_hw_number_t irq = irqd_to_hwirq(d);
-	unsigned int reg, shift;
-
-	/* There are four interrupts (8 bits each) per register */
-	reg = SPMI_SLV_3_0_EINT + d->hwirq / 4;
-	shift = (irq % 4) * 8;
-
-	mtk_spmi_writel(arb, pbus, PMIF_RCS_IRQ_MASK << shift, reg);
-}
-
 static void mtk_spmi_rcs_irq_enable(struct irq_data *d)
 {
 	struct pmif_bus *pbus = irq_data_get_irq_chip_data(d);
@@ -575,7 +568,6 @@ static int mtk_spmi_rcs_irq_set_wake(struct irq_data *d, unsigned int on)
 
 static const struct irq_chip mtk_spmi_rcs_irq_chip = {
 	.name			= "spmi_rcs",
-	.irq_eoi		= mtk_spmi_rcs_irq_eoi,
 	.irq_enable		= mtk_spmi_rcs_irq_enable,
 	.irq_disable		= mtk_spmi_rcs_irq_disable,
 	.irq_set_wake		= mtk_spmi_rcs_irq_set_wake,

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-spmi-rcs-ack-ac1191149b5f

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


