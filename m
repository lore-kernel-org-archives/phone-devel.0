Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454814;
	b=qHEjU8hIIkBu0rwUMZ2nwI1bPyQ6uCFIkuaCxEjO+k9pLmAJMyqY/SJqt25HCBNe5APe
	 sfa8DIL/xApStp2uuTRQUA2pcs42nv9fhwBD43hDVO6HvqkCVjzp8Br/3XJAAq/J4EXRm
	 akfT9RMzJkBdlH13PswQH7PbYaiAmQAuVmv5szTrD6vvdRJ+FViLq2IvETXQD/8bGTaNi
	 4F31H/MnX86tpUUgtHs1apv9zgLlh+7jk9Nu8T/g+PDjoweh4rD8ksyfWEFaQszJ9tmuU
	 WhCs5a6POEmVU3nKvK/JvnDeDt46bMoezfES5V71kz3hTc6PE+7uyHEUflVpFMSpd7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454814;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mv7RX1RgyjPiCYXpzLTxRpvCaAp3IRTFlggkI08aFE0=;
	b=fvCLprMVAtN6D9MW250Hmur72x4aivQ07xGr/sTQZmhUTHuFWMz8j849c7OEVKmh/I7+
	 Vm9cQruHM8Ru0o8QioyCQmTS/VgdJzlq59Ayd9hPrZBLZVvGnlCz/ZA9cOqEljB3mdewe
	 DlPjuUk2XQKSFUyCu3L/2Hb1rcb6vzKAtUzIyzOCue4Y3QxETJyz/7qVY27NwHxXMXcAu
	 bxJ9XVO3lrgHAyeMVovyCZ6aOcZbtueQZ+tZb/XVaZpWxGu32t8ubH5npuhtBQkefeGWp
	 BeEhf0pXkPw+PKUJ8IjkCfisr/NIsFZXtD3W/kEz5OSCpw8K3yNPRKPJFaFGTOQb5rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/aPEgDj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8409606A680;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/aPEgDj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454814;
	b=cgcV8U6K2WPJaPEOCHtuLJjvIv+u9XbTEKGUNljGlGXqqpPS9SYN9TkCjKB8LMCiEjpg
	 rvU+Q66EBtRFEnggrSZ4ryv/YKqG9bELfE518b7xGiDbBJjQPbNlGm7eVSh+1AdB+aKsX
	 s3Up7bksT7yDdcN5O7hPmWBU0afPt+IEw9G8ne/zn3PetRKDN3AZ4l1SyjdcxmfFp7Sc/
	 JR3VFiu8olzhtSofvwrwZTqQP8Dhp2u6SSaadq0IjCrBS0DI75/vfNOm+HOFZ+spaq7Nr
	 5jxALkjn882yw9HZL2zNAyr1fvoooE8ETg6pqVWvYPpN0OjsmpK6IyefWb1beQnowEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mv7RX1RgyjPiCYXpzLTxRpvCaAp3IRTFlggkI08aFE0=;
	b=CQMfse19heR4FTvWewq78tCLuXdHPNfbIvMQN09EEX7If/gou8alH9R1hgACp9NTXLjk
	 kELWUCAS8FyEC27VYHKL5sBqpO+Wh6mKQLD9CR+C+dnYYBhiTQcdL2NguXPeedXG9rT6z
	 xtfyDpPCwXNH+G5Z6stvg//86XM33PfPg8hc75YQ67HmJbWu59wbWi6106v4zDk/uHBfJ
	 lltRA5Y4RW5qeuaGA8glbBHQnQZIBHjz/FvBkKPDVVNXCkcIOnStaAMUd029DSRnboGwT
	 NazXIX3BbkL0Q4ZwxoB+UlPbVMpMhvQ1Jga5nlVJBu+jJFkyXzeKq07b6XqRZ0eKN/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E598E1F0156D;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454814;
	bh=mv7RX1RgyjPiCYXpzLTxRpvCaAp3IRTFlggkI08aFE0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h/aPEgDjtzZpmzQ4PjNovQ0sYCeAeJxUsJECLAQU2S0FoTdDOF8ocV1inJPSfVwXs
	 L7p40CBn+UrL3U5n1Z6trGdqWjchh1gVctB00hg7SjOFRQM+5t4HJ2OPQGfO8WEh8K
	 KmQiDCem/6Zb+KQS28fYrYCxqoWsQPjZlnt/xScUK9lbbjyySdKdafwqzw++lzxMgB
	 UM3ioMTBkqhSU4BPLc/3NZi08KJ8a7rpwx0jmDy7CKGL3W23YJ0MY1KAUrtMYGoTJy
	 GN3XEmitGU33FcZlqi5VGE2G+GlKonu1QV2SDa0BPdsFm3He415B9erxV3Gv5bybll
	 LISeNDpf+rICA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71D47548FF;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:13 +0530
Subject: [PATCH v3 04/16] ALSA: memalloc: Look up the SRAM pool by the
 generic sram property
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
Message-Id: <20261217-aries-audio-v3-4-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=1109;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=fvhlFec+l+mye8PyaOo3K8y4nJ3a+6rkokea/a3voiA=;
 b=wPBuw5dopxRl4DJt8WcAgAsm4MsjKpnjgzrRUqIE+WEyFGY4kJVY8UYEW0b4QW0+/jO7pDEOA
 3qp7Axvjw/WAe/iecRooFtZTzrNdEG+0Yf3Ft/4ta8SaxDAK7S78KzL
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The SRAM buffer allocator gets its pool from an "iram" property. That
was never documented as a generic property, while "sram" is the one
in the dtschema SRAM consumer binding.

Look up "sram" first and keep "iram" as a fallback, so that new
bindings can use the generic property and existing device trees still
work.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/core/memalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/core/memalloc.c b/sound/core/memalloc.c
index 8fec4a8fd219..8eeeba123494 100644
--- a/sound/core/memalloc.c
+++ b/sound/core/memalloc.c
@@ -430,7 +430,10 @@ static void *snd_dma_iram_alloc(struct snd_dma_buffer *dmab, size_t size)
 	void *p;
 
 	if (dev->of_node) {
-		pool = of_gen_pool_get(dev->of_node, "iram", 0);
+		/* "sram" is the generic property, "iram" the older one */
+		pool = of_gen_pool_get(dev->of_node, "sram", 0);
+		if (!pool)
+			pool = of_gen_pool_get(dev->of_node, "iram", 0);
 		/* Assign the pool into private_data field */
 		dmab->private_data = pool;
 

-- 
2.56.1


