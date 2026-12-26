Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273546;
	b=N2Zr97zBqdOCeWChcxnKoKt5YLvwIny4NV+XOC8OEg0jefyna+sNJ7ePeCdGJD1yJq7k
	 pt01ktG8PTEwubNIGtM52Vk29465vDTMDmlus6VtGWc51zcfqeyv3fIpe9PcXfAyzJlKj
	 GxkPBbjLD0D/oopTEeOX2xBkMQMjE2d+h0/FNvFnYgrBakKHg+YIfEGo1TMabWSyAS7yH
	 2pZGzcQhFGjl9bZc4Pr2MGDmkyGgoiUHP5BzBZBwRWNZJQoiEofDKlH+ZQZGtpCLjSlcI
	 7zIqr2iryrYVZKM7O1HOudgVFjs9bvDBNsHfC7Gp84OM4i1htuCGjW3yktN/Pe6Q1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
	b=WrMYxtUnWrBOvB7A47Ees9gHeUFhkimhcDX5Bd56tJ/CUJFamS6wbn255qTrcYh109+R
	 +tyDAAodO332UybBMR0DByGdpuZVYyEi7dONAwkjePfA4jFfD/1cJ8bgM8IxS9VkecRUe
	 as9a92Yca1j1PpZiQxhq606xbzxHYlLlhyXf3J6qTAwBkTANNuQmEnC4ZYc4nB1Ek56TD
	 35Lxhl16dwwGPPFdYS3uJUjeWqyV8fs3Zgr1H2/vY3NnX/89dhrKEmxcuGh3fJZd/ow3B
	 VrqsVZD5HlC0bn8D7wz3J2Nt18Ah80rBYH7m03b8e6b1psPB04xBLWZ8Lb6OfGyEHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EEF606A31A
	for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 08:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715e64388so24504055ad.0
        for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 00:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273545; x=1798878345; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=vdo7RB755b+fHo7DPbRpTWsAoW6yVLkEHNYRv3mo0wA5+LI1tBCFJO5AmdIwH3Wqk8
         rv1ZzwPQXIdidoFAtbQX9IdyL6mXu6v9VlFxh0t+PoS+wL4x6X6t8NkI/M7iGV/z99J6
         4g0aRsSxzxcZ3fpSY449+8FBvZVjy0gbisExnJQLYczA6G15ACLIYCAcas5z9/D/P/TA
         17mBTq0naelbr6y6V/a+oDYgP9o9ftztxWjK0kJyDBkC+Y/K6pfC2e31iI1ojT6r+l4f
         D0+UaYbu/0QUe2Dpxgkp2Wg9ld3+6fLaHoy+rjmWaFI/Y/cTK+xwmQXY2vMbQZUp2BKM
         f3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273545; x=1798878345;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=I9aeIzJ35Gx+U01WzH7WPtOWVeahR/wqJzzM6P6cbFXe6JCzAWHjDG05YW0XfrbTpK
         kWsQd8AjQ4yi4J/dfnL1UFRgZun3T8414igpqDx2wxXMWi7CYYH0nYG115NB17RXWjan
         TCJJO/a0fU8eH0g3uR63Pt7qwZK0IXw+zAZK5a3v96UpH5whFhE79U7XjGD3kBtTNktU
         4k9jsJ3F2WDnma5zJHUh+njeBpBUymsJE1SzQ+sRyafhkwRRtX19HTedQYVnLmqzQAbR
         S5ivNnIHsG7+F99qUIOjEUe0l3emT4EU/S1yOsXeO6ogj7ad0aVCxgDTe3E9wU+Rcm5j
         fH+w==
X-Forwarded-Encrypted: i=1; AL+hErHAtSpCLj5NIKLEEwM69w88QSfudRB5Y/EJa/Xs9C+eCZqDoD2UDvx5WliswMJ76lF+kmyf/onvrMmAeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Vr/nH6VxFkk2ePW7AWNkQkqZoiK4TczLE+mkC03PL82r9ZFw
	AG/aI8a67JoJBtiFJCNPWq5kYzFpLWpwE+t93ctLgfd/qtPo0MQw0hYv
X-Gm-Gg: AZFdTZcpU691x7T8pO6wU/LZDIsZp4aB5BTTSCAL7y3leET1xVdQmX7V3RMj7qDvGf2
	Obow1dBtLZ6k/2DLq8X6F4ckFn6ZdVBNJnbtiSxVBk1MI/HlXgs6zxugWa3yYCi5neietmSEjDc
	KACQv7j8BmueK3FNWrgMdSkVWFfeeYEbxaVreOzOKB9+vJ+WDGBF7V1eLzzfTypu3f1c3SvoZ4e
	atRv7npC0LxKj7pOLCqKIla4+1R4xsr6dVVPXh3zzV8T7QFid2pwQqDX8FX8n0fqym2ZxMU09FF
	8/7Y1HIwgV/5qT0OCKuhzWpMcgUo6ibzYMmRS9RilwZrK9DCf5pzOH9oASXCHlRDqb0ClMBEuES
	cBYDfvVDYeMBFsUElSBNX5wTD5Oco2H5yiPMSY13A/pGIgcxL25SYpCW5MlX0PBW8a1NG47vYMt
	b1sP8VTXG7TOQWzGmDxZH5S/n2gGxu1AUKxNVy2vVxtHNhdsab512dV4uXlWCcsVeNll0Z58bRA
	hzaZZmIdaXjbj6f/WYLzG0CzSfT03yyMd7hsXFLMWkCQ4Mns+nTV1k11BWOtRHY4SFFaGkVMEFM
	EiZAmypX1rZpOkHjbOnThtmOx8+64XRe/VOPL7J5E+6E8OHmsjhyceDgSZl3qz7scO4QWgu+gXY
	T1Sq5ZT8jCXzd2WrwvQr8ZDPpABr1BW031yabwSLyiV/IRN9Ai1cvnncbnXdbPVvfEdYVstFzvi
	mynCnBstLDUHzddn3qBpwXu44O7j1MlpxmD20xhg58
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f77228eb5cmr126087005ad.10.1798273545324;
        Sat, 26 Dec 2026 00:25:45 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (cm-110-169-31-154.revip16.asianet.co.th. [110.169.31.154])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm69622685ad.5.2026.12.26.00.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:44 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
In-Reply-To: <179805380349.962067.12850616260889876947.b4-review@b4>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
 <179805380349.962067.12850616260889876947.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:25:38 +0700
Message-ID: <179827353827.71063.3096957111192100203@gmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list

On Wed, Dec 23, 2026 at 07:23:23PM +0000, Mark Brown wrote:
> 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
> 	bt_stream->substream = NULL;
> 	return 0;
> }
>
> What stops control writes scheduling more work between the sync and the
> stream reset?

Nothing at the moment. btcvsd_loopback_set() calls
mtk_btcvsd_snd_set_state() without locking against open/close, and
clearing loopback puts both tx and rx into BT_SCO_STATE_RUNNING even if
a stream is closing or already closed.

I already sent v2 [1] dropping patch 1/2, though this close() change
stayed the same as v2 3/3 and still has that race. In v3 I'll serialize
open/close/prepare and btcvsd_loopback_set() with a mutex, keep closed
streams idle when loopback is cleared, and update state directly in
trigger() instead of calling mtk_btcvsd_snd_set_state().

[1] https://lore.kernel.org/r/20261217140017.38344-1-iasnezhkov@gmail.com

Thanks,
Ilia
