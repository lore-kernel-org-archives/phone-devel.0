Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321175;
	b=L8A8pseWPfs5BchcmQtlK3mNSGvteYXXLUQ9LeHEM+XEFxrmqZ+15SGbRPWo2fXt1f3g
	 PDyVb2ktZpOb5jtj92YsGP0LJN/HUkTCTS5vNhzP6ntituuKdUp4kE4Ihji28GYhYEZa2
	 dSduZRtMZIFeIHm9BrStkKKN2A+UT63jroJMpB9mQop2XfxL7kxnMiwKESBKxx8sRVkTp
	 CMcT3cSukXbXg+Ln5cyO51eAGI/nIgt/mgfeBm9F4dXnea07UCB4CLGGW9hjPafUnnQsT
	 PhIi6hyhsmyrAgSiogCErfrsoWK7FD+daZoQFNSjBqBV/SV6pAupmewxKWl62z6HckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
	b=zjNicCFiN8FgwBehXAVNH4neieDd2dwahs1oqhmPYXqp66RieGRZh4S2ZlvBudkIcY9t
	 yc2N0SrI0j8iLJ2kLFoKGpMshAQoYTwhpeZlJ4TAfYFtfV4qL6Bp8PtZaCcPn8lUUt4qe
	 yXX2MlrPLjKEoJ4dwcmJ520rWb56F6/6n9+ORuhX7LaIgbIgnhUvVsJpZdjR+cPB/JVSd
	 79HsxlMyusP2nRK0y4550zZ019JXViRSyxZ0XZAr3bhV09XT0sYu9MeYxkP/B4Z3lDxF9
	 bWH/Ie0SDFbiE+FI/JA46j9xWDNdfXv/i+dmsNVqKqLhF33kUNPcdEFGkANYA4D8/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UTDX/veo";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5E7606A320
	for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 21:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTDX/veo
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so6676989eec.1
        for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 13:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321174; x=1798925974; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=UTDX/veogiYA6Zg0lT9fHIBxb0C/K9f6vrujJHqhjp4UUgWuEmLgfYeGruHoyVty2N
         GbmnE4AAf5IUsgrJUPZms2TpzoR+Ue7uaQH3xA5IDJnN5phiV+9v/VdkhHI1t7oJfdjN
         GPuF+9Xgu647OvHjoP+y6dEpMaudumRGiW6bbDLXH0PXb5T57+OX4AscO4kSxO0VGVfW
         nCk8kHMaoTqNySDiHAIz0qgfgo2jlKi7x+FzVCiKt96IssUEhjsfR+zYz8Rp4bFDF4fY
         BoVspXnybdUUJLpDYIPe1mcCX7B0sqxgmQCfwggb3DE9FpSDFk/6+u45eHsnRHOQcGDA
         glUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321174; x=1798925974;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=K2SW2Sg1OBNNTQLePfD2NIKrt+ESv1TrGwarFyfAv9FAefbZgksEa43N0HiBIkx6aE
         QMftTwAg+yWhjQduk4zIYFUFo1UKKp/GOej4fM+3jiXvHcUTdBDyz32c4JjGOiRlkx/q
         raGtLWkIXHThC3nqSmNFuNUJkoXYNFaf/OaTF9Iqn0MqyyfHYzrpAQrdBi1x81Dx1Wov
         M5xfwlGI82HJxN1PLF8kc3uLC6fOfi94odY7b2f1WIEiH8wmSW6D5lRqO5m98RqZZo/p
         UqlMcqwi0i1E0vlc4AQ3I3a5qxT69/BW8sQLyM+Gc+2FcEMc/yM8eSKkqi0Qf0gpL9cA
         lM/A==
X-Forwarded-Encrypted: i=1; AL+hErGQI/fgoRWuS04elupfPES5Aw13ujzi+rZ0xl3Ci/zx1srAf184qEDnONkbGndVNGyKntyjpgIdbmJROA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHo8qCGsPh1mjP107JvPzN96BrnrcCDoDT3whLB62G4AAVYQKHp
	hvDaLwEgbPkzchM+XNtUmw462b2kJrV6DraWzL2ee2po7VcTElVv5qyr
X-Gm-Gg: AZFdTZe9+tZ6KtsIGJIvKKFFmcdgNy+A7MXglNzeWc3EzoD0d1s8y2m/bRQL27k+khJ
	1UpY/ufivET83PIp/CeS8jMfXSHqx86qU5qhSfgOJ6qAbY6V9+rPmbukinDmSjEZcIrJeLN8nGT
	bN1wPre+PtQTu40CDmiSWL9C1vkdZQkSL4oGx+2NW7V1frybdGY0ydaV+PXr/cpCHrW21eNk7ju
	t5z1RytwpjAX6hn8bqXNiZJFjMqPmoJ9KZksJ8neXYlpeKoL32YQuYloG1GD313gcjkEGYiZNkB
	WeGCnqVhk88Hyqa4cmF9GCRHel+Vh7PyYXEeUFv9Jp0A7x5LZvdZ4EINRiBgRam4MIMXkneGo1j
	aj5c6XgZFwYboEa4ULmKN6rOAVpOdAPtEEw1aPVkBb7ZuGHuALs4sGG4E0YXg6Ehz6GdgCQQo5c
	e/whXcwZdD5RU1LcmxByb4AESueArmUQgUSSl446KiQWWGgjDOxcPMXL/0aQAe4RcvfQ7t1yviS
	Xu/sM3JPfvQu383d1AHcRrWTPK2VS9lovv5iDfyf3wqQMdmgUUCeeJSyZxr+yPJvMTPvcPaJ2g+
	rYlCIdPtXO4DnVw7NNoTVsChOUKzfZiGLjSIUNmDBZeO1iOdNDqUBIUrO3g9g1x15evGhXbO6Gx
	tdT/7DGhUKeDTuw==
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr21401290eec.9.1798321174181;
        Sat, 26 Dec 2026 13:39:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28498601eec.20.2026.12.26.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:39:33 -0800 (PST)
Date: Sat, 26 Dec 2026 13:39:33 -0800
Message-ID: <405e3f13529784cb852e5a11a01a1e1c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the interrupt
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:20PM +0530, Venkat Yadlapati wrote:
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 6f14318f3b87..401e7143185e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
>  	struct mtk_pmic_keys_info *info = data;
>  	u32 key_deb, pressed;
>  
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &= info->regs->deb_mask;
> -
> -	pressed = !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed = irq == info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &= info->regs->deb_mask;
> +		pressed = !key_deb;
> +	}
>  
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

Sashiko's concern about IRQ ordering seems valid. Both
mt6358_irq_sp_handler() and the SPMI PMIC IRQ handler dispatch latched
bits in ascending order, so a quick release and re-press can run press
before release and leave the key stuck released while held.

Did you hit missed presses on regular taps, or mainly on power key
wakeup from s2idle? If MT6363_TOPSTATUS reflects live debounced state,
we could report the edge from the interrupt and then check deb_reg to
reconcile if the key has already moved to the opposite state.

Thanks.

-- 
Dmitry
