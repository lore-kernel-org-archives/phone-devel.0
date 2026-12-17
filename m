Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516021;
	b=YZZrZUrvC9ZJS6V7qCOpEL1qZzccghfJC59Hs9IKeZzwA+TNa7ZpOvw88t4QFVwHxaOJ
	 M4I/19rvh1xHpjBNQ+8wITdFrhKgKTF3QuYsxyJ2l+k5O7Uh+eC3wN1B0wzKyOFZfZ41I
	 X07LpaCH9vOCBckzHmYgbQTdnf/lfsEBcm1JYMkFYO+Zxx9PU9hPYpgYjxbZ//5Apk/qj
	 9XMoWD0suDI62aV4l/gTWdHvsUpKPAwwDQShCaX1th2LzkJlFvrXdAF+XW5XmW2l1W5yT
	 OF0fZ9wbFOonsfUuZctcPqeofXfYdYXPHenarqX/pvgxGlFwXR4t3oroiCZ1JzGLFFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516021;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8a3kvJtHucWT84hLpNmI7sRgMeCmNE8oR8olt6dh+n8=;
	b=mwvLVPQAcrS1Ns62x8kjsNowQ+E50vKUZvVPABbhS8NTcBn1ULhDAGgPQS0rRFz98TFu
	 ENOB2Xq2fvFkR7mSSlDdkonrZxXg2qaz1EyUWka4kZBEuk+KLQijjRqXtRrb+IPslJzp5
	 R7949w6uN63F136zrV+pyQ0bl1kdlEwMNNMQ64jnRgXDhoVU1fkzkTzDMZ6Wa5LHHPKyR
	 zn/S1VluCUw8jcxUZlBc+qozv1U5SjxOO2nnr9jNssElcuWZZWtoqq4mZ9NZjVj/5ExG1
	 9ZCZA0lkkGH14ruIqfOELbYcxVvFOlrz7WvmbIl+jNK9PuYOqlVuLQJRr/pCYwOcbWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThD2xvZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A930606A683;
	Thu, 17 Dec 2026 14:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThD2xvZn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516021;
	b=B07F5jxwkY6ie1/KuawucsqK3ektBPhhoe/BDa4VHdwiGRbnZPkKdMYrsVCULCM8FwDG
	 9EUfXhem0SIiNWbsgfhmjx0tEeC3VfuV2AkTgSNoM7SxcUdYueK33+xK4gCDu3RECz+wa
	 hh3MJrJOkYjxQOakVCZERrXzTE8fE93/60xLCf1vdEqoF2EdLVN3lY7e+QWUWhgc5D3rx
	 uWpkv0J7x/mMs7eTk2MKUF1/6HYRspdqL3mqmMIDUjldWAokpJR8Kw7gcx+getvF4Cghx
	 zNrGNf6ih4I1Ed8NRCUtdIDeh8i5t0K+oPYpkRJYfuOy39YdZGLlkmCN0TPCUsn59tQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516021;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8a3kvJtHucWT84hLpNmI7sRgMeCmNE8oR8olt6dh+n8=;
	b=CTwWMyxFJ7wbsDwYHMvGjOQUKANFhPAveEkezFKt6pDyIuKaEkLNHo1IOjGANKOxJAJu
	 6XeR7iTfbZlOjEUtfSmWYvWatJFrRPzSjSzgBvSF+tmtYxjoFWoYBfSzOm2HZLRZyO0U4
	 VdrZuQjYmJfYfEFMLKXWVuHvGkcc0MIhX0GIQbcALgdAwNALWeTyeUtdxxvpKAe4wB+GJ
	 EhQUQ30ofIxTM88bNx7ZzB0rMtIbq3PoI2zlNy0fIlVw1Cblzg/xmq6Ni87UrDBRF4QCl
	 OcBQVvmkG8XHwzZ3nFdPm3WXqisJdASt1sO315cAv82HIKdfI6o6qHyK68WOrihx+kQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 656901F01569;
	Thu, 17 Dec 2026 14:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516021;
	bh=8a3kvJtHucWT84hLpNmI7sRgMeCmNE8oR8olt6dh+n8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=ThD2xvZnMUYb69UzlpNrOrym8c9jPSCqByE9mIa2JANcJwtfInMt90JTGkUl8AIoE
	 Uoq3v5FviiQgCoKEHb2nocFRdlSJWOAzRi5fq2hhNF8uOMZWePR3s/vafSQEPg1KlE
	 RHIeFlpM42Q4n7tCd/VO1HsMFl8vDbV7ew+B375Rk6zgIbQUxlvDjAyYj6lGPCW6k2
	 kTRDvMMofymEVqG9NX5STc8R3qQleDM5QG+3ORHxxesdI4+rpc+de+ivORNV9LQ5G6
	 jReHzkdZBs2Zzxrn0SQhVc4cEHFeTFMNgksRUvm5g4Kv1jkIceAhX0vyUZL26BrV3U
	 p+i1foj2uu/4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E72A954D07;
	Thu, 17 Dec 2026 14:00:19 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: perex@perex.cz, tiwai@suse.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org
Subject: [PATCH v2 3/3] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
Date: Thu, 17 Dec 2026 14:00:20 +0000
Message-Id: <20261217140017.38344-4-iasnezhkov@gmail.com>
In-Reply-To: <20261217140017.38344-1-iasnezhkov@gmail.com>
References: <20261217140017.38344-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516017; l=2130;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=DKyjFAfJPBD9IiubeFlnwvUKgETPscDYVqGVmSoFIIg=;
 b=bkBALDdm08cnXhtxRZh+ZeOUwlR19ZYOF9McQgdhDvW6/r5/mfvtJzmMdx/lylzpE3XGuo8ra
 2MsEuNJZDqRDKreJM0zffMnnQ4i6em+bW/zU/HvukeYaBQxTB7/UjHg
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

In mtk_pcm_btcvsd_close(), mtk_btcvsd_snd_set_state() only calls
disable_irq(bt->irq_id) when both TX and RX streams have transitioned
to BT_SCO_STATE_IDLE. When one stream closes while the peer stream is
still active, the shared BTCVSD interrupt stays enabled and an in-flight
ISR can dereference bt_stream->substream after close clears it (or after
the substream is detached once close returns):

  CPU 0 (close TX, RX active)          CPU 1 (mtk_btcvsd_snd_irq_handler)
  ---------------------------          ----------------------------------
                                       if (bt->tx->state == RUNNING ||
                                           bt->tx->state == ENDING)
  mtk_btcvsd_snd_set_state(bt, tx, IDLE);
  /* rx->state != IDLE, IRQ stays on */
  bt->tx->substream = NULL;
                                         snd_pcm_period_elapsed(
                                             bt->tx->substream);
                                         /* NULL dereference / UAF */

Call synchronize_irq(bt->irq_id) in mtk_pcm_btcvsd_close() after setting
BT_SCO_STATE_IDLE and before clearing bt_stream->substream so any
in-flight handler finishes while substream is still valid, and any
subsequent handler observes BT_SCO_STATE_IDLE.

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Found and drafted with an AI coding assistant while bringing up MT6789.

 sound/soc/mediatek/common/mtk-btcvsd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index f0f1a6e..aaf4083 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -890,6 +890,7 @@ static int mtk_pcm_btcvsd_close(struct snd_soc_component *component,
 	dev_dbg(bt->dev, "%s(), stream %d\n", __func__, substream->stream);
 
 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
+	synchronize_irq(bt->irq_id);
 	bt_stream->substream = NULL;
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)



