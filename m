Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797137634;
	b=OyY1Bo1MmfkMzVIFqlSRHLthgCegI0NJaDWFq0/cxwHlhIlG2tLZl15iVhBNAWeJbo5s
	 S1KFn1/OL68OlsMYtcGLlGv7bqM/yF35SeXG4/Vyyx+wjRGpUcoBIsX3Ao6dC21ZwD7IC
	 sURCl6pcSmyga+n+mpI96mvvzoX9ApkCaKlNE/vxsZMI3w0ooyvSq2lq5NqreS9l6ZzZI
	 UiTAnAReIRTHd7KodP/kqBsmALvnSg9VJYD36H68nFSkm0/StAtnac0KTv4LJSGV30rvQ
	 gkWu4Ijc27LvaOdQa4kVXxiXU317BfaVWk0yYb/qrwxgirlJSwkH+aYrR/nvWjNB70A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z1UoMD8ubwr38mvs1HnQlfAk0sf6mhi6xHQw5Re6yBU=;
	b=hJzf/fRLNPM3JKI0NyPovOINeOT7S+TxBH/ATOhmOhTasNkeEXjZcM65uv9garEMIeXd
	 3T3TiUy/u/K9cB51pjx/jr9MIzQYo5O3ljT5uYUrsZri8KmISMJnBJvmPt47RJyISQKHz
	 krAnh3X/HS0gORtoVT+HHyIjUkVfm9KvYC9wpGeEyyS/0Do4FCyu3Kw6wEuaOf3ZQgaaD
	 5Tqt3B0Wh0ouMGuDdeeodWgczUz3t5GRKIT+LB8201K6OX4jIu+5FiOtjxm4xhyWh8M2C
	 s5YkzoL5jGbuRJhsBeYV8xszUAWI929+m4hNum0VoWw5YHCiVTbV8Asc0fYx4Fg6+Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATpGkkes;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27FA606A31D;
	Sun, 13 Dec 2026 04:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATpGkkes
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797137634;
	b=trfyethmXP5I+JPxWiQDJvFsjatWQmsdCxn3K5pDDVN6NLuwqRQKY9CEH1jBopKA8+6E
	 DHeWS7qJbi1SE1dw4ezYLoavH1BGehLtJe0ZsNUh/fUqGm/xSbMkOKWJsxIUHBSefRDUH
	 Rf4hD+FGeZ25CjPx9WUklV4OghYA22IoE0RL6EcyKF2l4bfTZ+hzW31sEa1lwF3rkxptm
	 UVniPUV5xxEZiH8pDCSYsVeBzF2QBVWyzh2b9e2hW4gqogRbRza42Wuu21X8sN441Bkl9
	 +WpAe42aPy2Bq/U/636sODXB9MWoedQX7NUGKngFq2eLYKNKB7iim8NPy99YVfi9t6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797137634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z1UoMD8ubwr38mvs1HnQlfAk0sf6mhi6xHQw5Re6yBU=;
	b=czuHZPOcauSIcK/0ny29B8NyZ2R3l9L+2Bs938mbhaIpbS1mraBAfbz7XGbX8Fjngro9
	 4o/O+EHBxZqkvh87ZUNUW2AJEJyGXDHPV82k1g0AjSaWzh9wcByRl6/Jj3Gn1WPH3j7dB
	 dxbKcwqNX0c2lehtElopp8qC4Yy/Q9pfrTuW/F2rRYTtZhU3FSlU/Z/XuzMWs/fjyqGG9
	 A322kAKl7f69HTdP/t50icx7h9am/QktIcSeyKa7yN7gN7AnS2q5w4oV6++weO9nASm5r
	 UPDH68BLV0kADrG0UyNV3nujzZMa4+/ejp+yb5s3fzsRot0mutdYhlZJR7U8cwFHwvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEFF31F01565;
	Sun, 13 Dec 2026 04:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137634;
	bh=z1UoMD8ubwr38mvs1HnQlfAk0sf6mhi6xHQw5Re6yBU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ATpGkkesYvd8KXm9h2CAatd2MjpbnvQqLwCahSZcuKnMiFPOCWI5Oo9F6PFhYiBaT
	 p6n4hraRzjTaPnYrbYcjXohViutgT8n9JlyLtaKTgIbpskhm/qTWxSFHGe/yhiNYic
	 MyU47WS+6OBphTWOih9b6Y84/1D61Vemnk2FTHbZaKwCYg36HSLvtWxuRLWTwkYyk3
	 w7qUrch+B0JezyXA2gz36ywPB+P3t0uY8zJG0QkF0fYOPxR+f8ZId+9hfCPqTiyKRk
	 rFW3E9lIb9ykty1xGs2MyeWRWwKkPMxgks4E1JiiPd2VyuySV7AOk96DY2FTivWFoG
	 g6S0QhfpPQGsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BDB0531FF;
	Sun, 13 Dec 2026 04:53:53 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 10:23:53 +0530
Subject: [PATCH v2] spmi: mtk-pmif: Acknowledge RCS interrupts in the
 thread handler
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
Message-Id: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4Xs2TVsiyZ48j8Ih1KKrAZKukgkh
 H+3xbuHObzkzcwG4gI7gVu2QXALC/sxgjplYHszPhxyGxlUrq6kSKNJOso0MAYraOwrhqgkKsr
 m0kEsTsF1/DlGq/rH8m6ezs5pKRk9y+zDerwulLy/BwshodZa6bbIC5c399X03p+tH6De9/0LS
 of00MYAAAA=
X-Change-ID: 20261213-aries-spmi-rcs-ack-ac1191149b5f
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797137632; l=4025;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=nUhVR22M23WPxdW2pYYXS/OxysNm6paW9tT5Mzlz3wI=;
 b=kpUkQVq9a99gc1RNZ41oR8z6vsuIAY9B0Vl1yllqGRMUYLfhYHo6EzU78VChjxsxCNrjadXuz
 +nPZwWZuUVqA3rHK4KCQaK/ZlrCuRPGmarnCYj4OvTVJHMWvVbdkk5J
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The RCS interrupt handler never acknowledges the bank of a slave whose
interrupt it handles in the SPMI_SLV_x_EINT registers: the .irq_eoi()
callback that does it is not called by handle_level_irq(), used for the
child interrupts when the RCS interrupt was added, nor by
handle_nested_irq(), used since it became a threaded nested one. The
bank stays set after the device driver has handled and cleared its own
interrupt, and as the RCS interrupt is level triggered, it fires again
immediately and forever. On the OnePlus Pad (MT6983), the interrupt of
the MT6363 PMIC fired 100000 times in the first four seconds of boot,
until the spurious interrupt detector disabled it, taking the power key
down with it.

Acknowledge the bank in the thread handler, before calling the nested
handler, so that a request the slave sends while it is being handled is
latched again rather than lost, and drop the unused .irq_eoi() callback.

Fixes: ab1b3469fc28 ("spmi: mtk-pmif: Implement Request Capable Slave (RCS) interrupt")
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
Changes in v2:
- Acknowledge the bank before calling the nested handler, not after it,
  so that a request sent while it is handled isn't cleared with it
  (as the vendor driver does).
- .irq_eoi() was never called, not even before b05a50e2bd26: fix the
  commit message and point Fixes: at ab1b3469fc28.
- Link to v1: https://patch.msgid.link/20261213-aries-spmi-rcs-ack-v1-1-33323d404e0b@yahoo.com
---
 drivers/spmi/spmi-mtk-pmif.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 36329eec2bdd..1ef94ad1f58c 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -528,6 +528,14 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
 				continue;
 			}
 
+			/*
+			 * Acknowledge the bank before the nested handler: an RCS
+			 * request the slave sends while it is handled is then
+			 * latched again, instead of being cleared with this one.
+			 * The interrupt is oneshot, so it stays masked until the
+			 * thread returns.
+			 */
+			mtk_spmi_writel(arb, pbus, bank_mask, i);
 			handle_nested_irq(virq);
 			irq_handled = true;
 		}
@@ -536,20 +544,6 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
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
@@ -575,7 +569,6 @@ static int mtk_spmi_rcs_irq_set_wake(struct irq_data *d, unsigned int on)
 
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


