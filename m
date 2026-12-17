Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516020;
	b=T7oAWTpATS5O3tITjcVAauGXkatAlP69ZOXu9vx8F8gzRXUU0Pujq30xriRaFUD4G3mA
	 p/JC5pZn1yxbDaDBYq8NXPwTA5JeKNbJ1t3UE1DJf8gvTkCUGX/bP+jfqMkBFQavc4gme
	 BIzprqvqXurprkd6SqX900tCiYFIeFAPZM0ohrVU0ZmlRE40S3u6dKnvi6xPqMy2IfUvK
	 7X8sAH7ilHyyX7icHqZFiINjLN54ZjREJs+3b6pCisKWfzW5bpdQgwaTEjlPH4tK/uKHE
	 RzAZf00Pz9KpkUN3tJoQR7llclXQV/p2Exghiq90rpiajCafbXUr5L0AAoGlAyqQDZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516020;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QT6/P/5wb9NA9IOS0an+45H+8ZmJgTe2ep/D9nk3NW0=;
	b=tIaGOFLkFT+0oegfF7ba0u62E8K4imHbsDdG93ERhRFey2AO5GAC4TUGE89UiNnZdURq
	 dsaxvjhLvzxQqc0RZN11N270DDzGFwbeEB04ZGalRkxMCqOgo28nKoNt4Moe1nrKI8Bvu
	 SiT2+eWQhArXLBKBTrBqFLDlqUm4y9SEgTKJlZHCmDmElmdrriks4FewLahy6fTuPR9yX
	 duOsW9VD1FjQTP3aGSV1qjY3Es0vl2/L0phX7AsK4i3joyERv5z8D17nMWXg3cVE4/Gl/
	 vB72psLiTFOX5FRCognTzBBcxNw6pA5VjAI0zbllTzgoYFsSu4rmNiHSAwinmY5MkKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlUaKSiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47DE606A32E;
	Thu, 17 Dec 2026 14:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlUaKSiT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516020;
	b=kwx4E5htfLcVNd+/ss5fa8vMFV+ekQ9kgcWUYjXgV1r8aFqGED9WKMVyDeCfA17/AM/Q
	 q4GXwc5c1mWcDBBHXK10WUKatkV5S7D0749mnwV/mPB86I8Bs99/9rhNaR2JJF32EMAYo
	 0+vPHIGXXDPw56Uu1MmSwxZYRS9vDardPQ1KkROWLFBxNVM7EVCgp5pkMSrsS5qxAnP1Q
	 zHhUq8Pv9d92OsB5X2xy5IeHz6tj1QTQYB/QNLcb+aoxjFrikww+1O919Oz9z/t8/trxj
	 XN6MNWHHaXqMKKTmKPdPKSzR0UBNij1LeWBfAtmMHguY5VZsMlWqr3of5s9pGBGbnBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516020;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QT6/P/5wb9NA9IOS0an+45H+8ZmJgTe2ep/D9nk3NW0=;
	b=3hYhSjyg1IbsQ2yjcQEOUfLThmH1yChH6x9BqRDVL8+aKVDvX3tsPNhKAKAAjDDgJRfS
	 1boGqP89rT6TPqfvT6gehHRj7F8XLRipfvRoL3rpGT17e7qZtGsfFXfXfTAqchag6w10Y
	 8FEmRtlolDq5mjkZbz52GOulFHnWM8oqzHhez3pZOKJ9gso+EBt5JopVx5oyMrOGRyt+J
	 df6jTDauWLndhMyMtCentbITN4CNkXEWEIz0aSKk5n3hwpUx66aZgVpK5fHgozFLRszr8
	 dMRNtMOuz1FrqoAqcWjTK0jEuyqcG3PUyYvzNiYfZz3wIgU3mLBYPcFFJjbrnY3efTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B35AB1F00936;
	Thu, 17 Dec 2026 14:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516020;
	bh=QT6/P/5wb9NA9IOS0an+45H+8ZmJgTe2ep/D9nk3NW0=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=RlUaKSiTOMCzB+j8n0NiErKg657IYL8JJAYqRfIho56/o2N0wo5vS8foOVP58JDra
	 /ddWbRjTNvzmIuxRu0iebiQx1OmPTNnFk7TofuYlM4pylIQy7ufXsR0GaWtjr0HLaC
	 0ka18jgzGySNp02Y+qy+L4xuC/bEJbQBiMvAf5sHk/k7Hd2SpVsX5yYXl5SX3dZzRK
	 11zVmmKYZg2yPe/KHynQ+5QlDQ5hINJVT5MJVHfmydfWN+0RZHKV0oaYm9u4izC4VA
	 Wtqp5gZJzqIP7+2M4uFZoGR9SdHvCSaGVIyAgQDzgmuUjJ2SqpOJ1NBnf5CmClRkob
	 tkqaJAxr2++BA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4432A54CE7;
	Thu, 17 Dec 2026 14:00:19 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: perex@perex.cz, tiwai@suse.com, lgirdwood@gmail.com, broonie@kernel.org
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org
Subject: [PATCH v2 0/3] ALSA: pcm / ASoC: mtk-btcvsd: guard NULL dma_area
 silence and close IRQ race
Date: Thu, 17 Dec 2026 14:00:17 +0000
Message-Id: <20261217140017.38344-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516017; l=2410;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=m6P3jh4sRzgZpB+ep14WYSt7/ZKEmFp6ES1F8218fx8=;
 b=bs9kqf0uQN9fG6cI21u4Y5cOkRnELwda/FJi6FiwupsKyo0FkiMTRFIhBP7Y+LsJbIRc7GId4
 ZkPxkFHePUxAbVNyTDNK1qzAdPbObwGLIGrh75N/Dlli1eLaZp5aHmO
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

This three-patch series fixes a NULL runtime->dma_area dereference in
ALSA PCM silence handling triggered by mtk-btcvsd during Bluetooth SCO
voice calls, cleans up mtk-btcvsd's misleading MMAP advertisement, and
closes a close()-vs-IRQ race in mtk-btcvsd:

1. Guard ALSA PCM silence paths (snd_pcm_playback_silence(),
   __snd_pcm_lib_xfer(), and fill_silence()) when a .copy-only driver
   provides neither .fill_silence nor runtime->dma_area.
2. Drop SNDRV_PCM_INFO_MMAP and the stale runtime->dma_bytes assignment
   from mtk-btcvsd since it transfers encoded CVSD/mSBC packets solely
   through .copy without a DMA ring buffer.
3. Call synchronize_irq(bt->irq_id) in mtk_pcm_btcvsd_close() before
   clearing bt_stream->substream so closing one stream while the peer
   stream stays active cannot race with an in-flight ISR.

Patch 1 targets ALSA core (sound/core/pcm_lib.c) and has no build
dependency on patches 2-3 (sound/soc/mediatek/common/mtk-btcvsd.c), so
they can be applied independently to sound and ASoC trees if preferred.

Changes in v2:
- Replaced v1's dummy SNDRV_DMA_TYPE_VMALLOC buffer via removed
  .pcm_construct in mtk-btcvsd with an ALSA core guard in
  sound/core/pcm_lib.c (Patch 1) and split out the mtk-btcvsd
  SNDRV_PCM_INFO_MMAP / dma_bytes cleanup (Patch 2), addressing both
  Sashiko AI review findings (.pcm_construct -> .pcm_new build break in
  asoc/for-next and unread vmalloc buffer stalling NULL writei /
  allocating unused capture memory).
- Patch 3: unchanged from v1 Patch 2/2.

v1: https://lore.kernel.org/r/20261217000841.23794-1-iasnezhkov@gmail.com

Testing note: Reproduced the NULL pointer dereference panic during live
Bluetooth SCO voice calls on MT6789 (Linux 6.18 GKI with out-of-tree
mtk_btcvsd derived from mainline mtk-btcvsd.c); verified patch
applicability against both tiwai/sound for-next and broonie/sound
for-next.

Found and drafted with an AI coding assistant while bringing up MT6789.

Ilia Snezhkov (3):
  ALSA: pcm: guard silence paths against NULL dma_area
  ASoC: mediatek: mtk-btcvsd: drop misleading SNDRV_PCM_INFO_MMAP
  ASoC: mediatek: mtk-btcvsd: synchronize IRQ before clearing substream
    on close

 sound/core/pcm_lib.c                   | 8 +++++++-
 sound/soc/mediatek/common/mtk-btcvsd.c | 5 ++---
 2 files changed, 9 insertions(+), 4 deletions(-)

-- 
2.54.0 (Apple Git-157)



