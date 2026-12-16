Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438169;
	b=lJMb60o1Pfc4NAMdCHBKc0PTdqlpZXNdmPa1d1vdfosjUACJ8tYEs7rAErVE94reoIEb
	 8PcaaV4w8+saVd+CGgOg+IpQvA7fltmXfcAmvGvthMsHkOmw3g7UIP8ITtBhWTIXmBcP2
	 0lWNlEoZmk1/fQUCd1CzsrcjYylm3l/8NwZxJkYv5JHqemVJ+tHPzbysD+pLWKBh5dkqd
	 bHgIHlh+AzYV6vqWf18Pq/5DMLTq9aDrrrIu+14HWHvZ2BF1hSAfcB0FYyjl1UvhOWUs7
	 KPUIT8CShF37bSo4oEZYlJKYsa6WeUmm0PpHGAYBdN/AaaE/kl5uQbng8SJrq3Lj6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438169;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xjDS1EXVF8eZV6Z2s0EeQF7kA2qkEZ9ktXIJhhgydbc=;
	b=FPM44u4v1Dtqk5zLIShoK6DMOuOzEXc8GD/mXY3PLA8h1PK2I1AO4l1FECXeyDrn+5yV
	 MYrXt9aqAuZL6gdaol0E6AXxwJYRPuVz9vq7plKgowPTDe9BttRYc9n6a2eXIC5FNUnSh
	 acEsyTs6f6KmBJb1WS7pLF4uCIQei7kfVbJiVrl8Dm3W57ppm/n+3s2eyppXowjRsg0or
	 7CQnv6ighaXdr17M6uanQts93t1WRyXl0IruHOobbAhnkzKFZ20OK6hwSz9pseuKLUy+q
	 tRLaLRZ+tdz3rpBcEL+zxSHRdrDaFk+V4I6dscu09aO3v/Xjwr6g6gDJRQPqRkdRYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=ghfu2EsK;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C140606A31D;
	Wed, 16 Dec 2026 16:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C140606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=ghfu2EsK
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 7E3475340237;
	Wed, 16 Dec 2026 17:22:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797438159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=xjDS1EXVF8eZV6Z2s0EeQF7kA2qkEZ9ktXIJhhgydbc=;
	b=ghfu2EsKPYm0uaO0hwJ6DEI8ctizPSAh62NU98o9yE+g+RG9fY4aWCKb63/1wiSyHcgRMb
	4HARrwzVBA1szzupz0wjnWHsZJUjcRzC9pv4gyEZmQzzhz9yO3izarBt9rFOaFUjgZHaeg
	pVWp3DvCNm6qQl2zjkRJJZiJIPCbb3g=
Message-ID: <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
Date: Wed, 16 Dec 2026 17:22:39 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/14] ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
To: venkat.yadlapati@yahoo.com, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 bui duc phuc <phucduc.bui@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
 Stephan Gerhold <stephan@gerhold.net>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-13-1bfa21fab238@yahoo.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261216-aries-audio-v2-13-1bfa21fab238@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 17:02, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The TFA9873 and TFA9874 are of the same family as the TFA9865 and share
> its control registers, but have no fixed initialization sequence. The
> revision specific settings of the NXP driver are written with the keys
> open, and the board settings (TDM slot setup, boost and protection) come
> from the NXP container file: the bitfield writes of the device at the
> I2C address and of its "speaker" profile.
> 
> The container holds the board tuning of the amplifiers and is shipped
> with the vendor software of the device. Its format isn't documented, so
> only the bitfield write lists are read from it, each offset checked
> against the file. A board can name its own file with firmware-name.
> 
> The amplifiers of a board can share a reset line, so write all of them
> each time the amplifier powers up and don't cache the registers.
> 
> Speaker protection runs on a DSP outside of the amplifier and isn't
> supported. Unlike the TFA9894 of the TFA2 driver RFC [1], these chips
> have no CoolFlux DSP to bypass, and they use the TFA9865 control
> registers, so they are added here.
> 
> [1] https://lore.kernel.org/all/20260802-tfa98xx-upstream-v1-0-4dd55cdd658a@ixit.cz/
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   sound/soc/codecs/Kconfig   |  13 +-
>   sound/soc/codecs/tfa9865.c | 456 ++++++++++++++++++++++++++++++++++++++++++++-
>   2 files changed, 459 insertions(+), 10 deletions(-)
> 
> diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
> index 14cfa00e6b58..fbd6e9b57b98 100644
> --- a/sound/soc/codecs/Kconfig
> +++ b/sound/soc/codecs/Kconfig
> @@ -2382,14 +2382,17 @@ config SND_SOC_TDA7419
>   	select REGMAP_I2C
>   
>   config SND_SOC_TFA9865
> -	tristate "NXP/Goodix TFA9865 amplifier"
> +	tristate "NXP/Goodix TFA9865, TFA9873 and TFA9874 amplifiers"
>   	depends on I2C
>   	select REGMAP_I2C
> +	select FW_LOADER
>   	help
> -	  Enable support for the NXP (now Goodix) TFA9865 mono class-D
> -	  speaker amplifier with boost converter. The amplifier has no DSP,
> -	  speaker protection is left to the host. The driver supports the
> -	  B0 revision of the chip with 32-bit I2S slots.
> +	  Enable support for the NXP (now Goodix) TFA9865, TFA9873 and
> +	  TFA9874 mono class-D speaker amplifiers with boost converter. The
> +	  amplifiers have no DSP, speaker protection is left to the host.
> +	  The driver supports the B0 revision of the TFA9865 with 32-bit I2S
> +	  slots. The TFA9873 and TFA9874 board settings are loaded from an
> +	  NXP container file (tfa98xx.cnt by default).
>   
>   	  To compile this driver as a module, choose M here: the module
>   	  will be called snd-soc-tfa9865.
> diff --git a/sound/soc/codecs/tfa9865.c b/sound/soc/codecs/tfa9865.c
> index 37d51769a9a6..70da15646744 100644
> --- a/sound/soc/codecs/tfa9865.c
> +++ b/sound/soc/codecs/tfa9865.c
> @@ -1,23 +1,34 @@
>   // SPDX-License-Identifier: GPL-2.0-only
>   /*
> - * Driver for the NXP TFA9865 mono class-D speaker amplifier
> + * Driver for the NXP TFA9865, TFA9873 and TFA9874 mono class-D speaker
> + * amplifiers

First part of the feedback (definitely people will have more).

Do not list names here. Just say TFA1 here (or group of the codecs), if you 
don't everyone who adds additiona TFA98xx something will update it.

[...]

> +	unsigned int i;
> +	int ret;
> +
> +	for (i = 0; i < n; i++) {

use C99 where suitable please

> +		unsigned int reg = list[i].field >> 8;
> +		unsigned int pos = (list[i].field >> 4) & 0xf;
> +		unsigned int len = (list[i].field & 0xf) + 1;
> +
> +		ret = regmap_update_bits(tfa9865->regmap, reg,
> +					 GENMASK(pos + len - 1, pos),
> +					 list[i].value << pos);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Write the revision specific settings. As in the NXP driver, they are
> + * protected by key 2 rather than by the hide/unhide key, which is closed
> + * again once the keys are written. Both keys are locked afterwards.
> + */
> +static int tfa9873_write_opt(struct tfa9865 *tfa9865)
> +{
> +	struct regmap *regmap = tfa9865->regmap;
> +	unsigned int seed;
> +	int ret, err;
> +
> +	if (!tfa9865->num_opt)
> +		return 0;
> +
> +	ret = regmap_write(regmap, TFA9865_HIDE_UNHIDE_KEY, TFA9865_HIDE_UNHIDE_KEY_UNHIDE);
> +	if (ret)
> +		return ret;
> +	ret = regmap_read(regmap, TFA9865_KEY1_SEED, &seed);
> +	if (!ret)
> +		ret = regmap_write(regmap, TFA9865_KEY1, seed ^ 0x005a);
> +	if (!ret)
> +		ret = regmap_write(regmap, TFA9865_KEY2, 0x005a);
> +	err = regmap_write(regmap, TFA9865_HIDE_UNHIDE_KEY, 0);
> +	if (!ret && !err)
> +		ret = regmap_multi_reg_write(regmap, tfa9865->opt, tfa9865->num_opt);
> +
> +	err = regmap_write(regmap, TFA9865_HIDE_UNHIDE_KEY, TFA9865_HIDE_UNHIDE_KEY_UNHIDE);
> +	if (!err)
> +		err = regmap_write(regmap, TFA9865_KEY2, 0);
> +	if (!err)
> +		err = regmap_write(regmap, TFA9865_KEY1, 0);
> +	if (!err)
> +		err = regmap_write(regmap, TFA9865_HIDE_UNHIDE_KEY, 0);
> +
> +	return ret ?: err;
> +}
> +
> +static int tfa9873_power_up(struct tfa9865 *tfa9865)
> +{
> +	int ret;
> +
> +	ret = tfa9873_write_opt(tfa9865);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * (Re)write the board settings, the amplifiers can share a reset
> +	 * line. No I2CR soft reset here: the chip drops I2C writes for a
> +	 * while after it, losing part of the settings.
> +	 */
> +	ret = tfa9873_write_bf_list(tfa9865, tfa9865->cnt_init, tfa9865->num_cnt_init);
> +	if (ret)
> +		return ret;
> +	ret = tfa9873_write_bf_list(tfa9865, tfa9865->cnt_prof, tfa9865->num_cnt_prof);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_set_bits(tfa9865->regmap, TFA9865_SYS_CTRL1, TFA9865_SYS_CTRL1_MANSCONF);
> +	if (ret)
> +		return ret;
> +
> +	/* Leaves power down once the I2S clocks run */
> +	return regmap_clear_bits(tfa9865->regmap, TFA9865_SYS_CTRL0,
> +				 BIT(TFA9865_SYS_CTRL0_PWDN));
> +}
> +
> +static int tfa9873_amp_event(struct snd_soc_dapm_widget *w,
> +			     struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +	struct tfa9865 *tfa9865 = snd_soc_component_get_drvdata(component);
> +	int ret;
> +
> +	guard(mutex)(&tfa9865->lock);
> +
> +	if (SND_SOC_DAPM_EVENT_ON(event)) {
> +		ret = tfa9873_power_up(tfa9865);
> +		if (ret)
> +			return ret;
> +		tfa9865->powered = true;
> +		return tfa9865_update_ampe(tfa9865);
> +	}
> +
> +	tfa9865->powered = false;
> +	ret = tfa9865_update_ampe(tfa9865);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_set_bits(tfa9865->regmap, TFA9865_SYS_CTRL0,
> +			       BIT(TFA9865_SYS_CTRL0_PWDN));
> +}
> +
> +static const struct snd_soc_dapm_widget tfa9873_dapm_widgets[] = {
> +	SND_SOC_DAPM_OUTPUT("OUT"),
> +	SND_SOC_DAPM_OUT_DRV_E("Amp", SND_SOC_NOPM, 0, 0, NULL, 0, tfa9873_amp_event,
> +			       SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
> +	SND_SOC_DAPM_AIF_IN("AIFINL", "Playback", 0, SND_SOC_NOPM, 0, 0),
> +};
> +
> +static const struct snd_soc_dapm_route tfa9873_dapm_routes[] = {
> +	{"Amp", NULL, "AIFINL"},
> +	{"OUT", NULL, "Amp"},
> +};
> +
> +static const struct snd_soc_component_driver tfa9873_component = {
> +	.dapm_widgets		= tfa9873_dapm_widgets,
> +	.num_dapm_widgets	= ARRAY_SIZE(tfa9873_dapm_widgets),
> +	.dapm_routes		= tfa9873_dapm_routes,
> +	.num_dapm_routes	= ARRAY_SIZE(tfa9873_dapm_routes),
> +	.use_pmdown_time	= 1,
> +	.endianness		= 1,
> +};
> +
> +static int tfa9873_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
> +{
> +	if ((fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK) != SND_SOC_DAIFMT_CBC_CFC)
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +
> +static const struct snd_soc_dai_ops tfa9873_dai_ops = {
> +	.set_fmt = tfa9873_set_fmt,
> +	.mute_stream = tfa9865_mute_stream,
> +	.no_capture_mute = 1,
> +};
> +
> +static struct snd_soc_dai_driver tfa9873_dai = {
> +	.name = "tfa9873-hifi",
> +	.playback = {
> +		.stream_name	= "Playback",
> +		.formats	= SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
> +				  SNDRV_PCM_FMTBIT_S32_LE,
> +		.rates		= SNDRV_PCM_RATE_48000,
> +		.channels_min	= 1,
> +		.channels_max	= 2,
> +	},
> +	.ops = &tfa9873_dai_ops,
> +};
> +
> +/* No cache: the amplifiers can share a reset line */
> +static const struct regmap_config tfa9873_regmap = {
> +	.reg_bits = 8,
> +	.val_bits = 16,
> +	.max_register = 0xff,
> +	.cache_type = REGCACHE_NONE,
> +};
> +
> +/* Container descriptor types */
> +#define TFA9873_DSC_PROFILE		1
> +#define TFA9873_DSC_BITFIELD		16
> +#define TFA9873_DSC_DEFAULT		17
> +
> +#define TFA9873_CNT_NDEV		40
> +#define TFA9873_CNT_INDEX		46
> +#define TFA9873_CNT_DEV_LEN		12
> +#define TFA9873_CNT_PROFILE_LEN		8
> +
> +/*
> + * Container descriptors hold a 24 bit offset. Return the @len bytes at
> + * @extra bytes past it, if they are all inside the file.
> + */
> +static const u8 *tfa9873_cnt_ptr(const struct firmware *fw, u32 desc,
> +				 size_t extra, size_t len)
> +{
> +	size_t ofs = desc & 0xffffff, end;
> +
> +	if (check_add_overflow(ofs, extra, &ofs) ||
> +	    check_add_overflow(ofs, len, &end) || end > fw->size)
> +		return NULL;
> +
> +	return fw->data + ofs;
> +}
> +
> +/* A NUL terminated string inside the file, or "" */
> +static const char *tfa9873_cnt_str(const struct firmware *fw, u32 desc)
> +{
> +	const char *s = (const char *)tfa9873_cnt_ptr(fw, desc, 0, 1);
> +
> +	if (!s || !memchr(s, 0, fw->data + fw->size - (const u8 *)s))
> +		return "";
> +
> +	return s;
> +}
> +
> +/* Collect the bitfield writes of a list of @n items, up to a "default" marker */
> +static int tfa9873_cnt_collect(struct device *dev, const struct firmware *fw,
> +			       const u8 *items, unsigned int n,
> +			       struct tfa9873_bf **out, unsigned int *num)
> +{
> +	struct tfa9873_bf *list;
> +	unsigned int i, k = 0;
> +
> +	list = devm_kcalloc(dev, n, sizeof(*list), GFP_KERNEL);
> +	if (!list)
> +		return -ENOMEM;
> +
> +	for (i = 0; i < n; i++) {
> +		u32 desc = get_unaligned_le32(items + 4 * i);
> +		const u8 *bf;
> +
> +		if (desc >> 24 == TFA9873_DSC_DEFAULT)
> +			break;
> +		if (desc >> 24 != TFA9873_DSC_BITFIELD)
> +			continue;
> +		bf = tfa9873_cnt_ptr(fw, desc, 0, 4);
> +		if (!bf)
> +			return -EINVAL;
> +		list[k].value = get_unaligned_le16(bf);
> +		list[k].field = get_unaligned_le16(bf + 2);
> +		/* The field must fit in its 16 bit register */
> +		if (((list[k].field >> 4) & 0xf) + (list[k].field & 0xf) + 1 > 16)
> +			return -EINVAL;
> +		k++;
> +	}
> +
> +	*out = list;
> +	*num = k;
> +
> +	return 0;
> +}
> +
> +static int tfa9873_parse_container(struct tfa9865 *tfa9865, struct device *dev,
> +				   const struct firmware *fw, u8 addr,
> +				   const char *profile)
> +{
> +	const u8 *data = fw->data;
> +	unsigned int ndev, i, j;
> +
> +	if (fw->size < TFA9873_CNT_INDEX || memcmp(data, "PM", 2))
> +		return -EINVAL;
> +	ndev = get_unaligned_le16(data + TFA9873_CNT_NDEV);
> +	if (fw->size - TFA9873_CNT_INDEX < 4 * ndev)
> +		return -EINVAL;
> +
> +	for (i = 0; i < ndev; i++) {
> +		u32 desc = get_unaligned_le32(data + TFA9873_CNT_INDEX + 4 * i);
> +		const u8 *entry = tfa9873_cnt_ptr(fw, desc, 0, TFA9873_CNT_DEV_LEN);
> +		const u8 *items;
> +		unsigned int n;
> +		int ret;
> +
> +		if (!entry || entry[2] != addr)
> +			continue;
> +		n = entry[0];
> +		items = tfa9873_cnt_ptr(fw, desc, TFA9873_CNT_DEV_LEN, 4 * n);
> +		if (!items)
> +			return -EINVAL;
> +
> +		ret = tfa9873_cnt_collect(dev, fw, items, n, &tfa9865->cnt_init,
> +					  &tfa9865->num_cnt_init);
> +		if (ret)
> +			return ret;
> +
> +		for (j = 0; j < n; j++) {

Two inherited for cycles, would it make sense to call it a function here?

> +			u32 pdesc = get_unaligned_le32(items + 4 * j);
> +			const u8 *prof = tfa9873_cnt_ptr(fw, pdesc, 0, TFA9873_CNT_PROFILE_LEN);
> +			const u8 *pitems;
> +			unsigned int pn;
> +
> +			if (pdesc >> 24 != TFA9873_DSC_PROFILE || !prof)
> +				continue;
> +			if (strcmp(tfa9873_cnt_str(fw, get_unaligned_le32(prof + 4)), profile))
> +				continue;
> +			/* The count includes the name */
> +			if (!prof[0])
> +				return -EINVAL;
> +			pn = prof[0] - 1;
> +			pitems = tfa9873_cnt_ptr(fw, pdesc, TFA9873_CNT_PROFILE_LEN, 4 * pn);
> +			if (!pitems)
> +				return -EINVAL;
> +
> +			return tfa9873_cnt_collect(dev, fw, pitems, pn, &tfa9865->cnt_prof,
> +						   &tfa9865->num_cnt_prof);
> +		}
> +
> +		dev_warn(dev, "no profile '%s'\n", profile);
> +		return 0;
> +	}
> +
> +	return -ENODEV;
> +}
> +
> +static int tfa9873_init(struct tfa9865 *tfa9865, struct device *dev)
> +{
> +	struct i2c_client *i2c = to_i2c_client(dev);
> +	const char *fw_name = "tfa98xx.cnt", *profile = "speaker";
> +	const struct firmware *fw;
> +	unsigned int val;
> +	int ret;
> +
> +	ret = regmap_read(tfa9865->regmap, TFA9865_REVISIONNUMBER, &val);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read revision number\n");
> +
> +	if (FIELD_GET(TFA9873_REVISIONNUMBER_REV, val) != tfa9865->data->revision)
> +		return dev_err_probe(dev, -ENODEV, "unknown revision number %#x\n", val);
> +
> +	/* Without a reset line, start from the register defaults too */
> +	if (!tfa9865->reset_gpiod) {
> +		ret = regmap_write(tfa9865->regmap, TFA9865_SYS_CTRL0, TFA9865_SYS_CTRL0_I2CR);
> +		if (ret)
> +			return ret;
> +		/* The chip ignores I2C writes for a while after the reset */
> +		usleep_range(5000, 6000);
> +	}
> +
> +	if (tfa9865->data->revision == TFA9874_REVISION) {

Looking more and more at it, the tfa9865 could be renamed to tfa98xx or 
something like that. IMHO unpleasant to read, but maybe it's just my OCD...

> +		switch (FIELD_GET(TFA9873_REVISIONNUMBER_MTP, val)) {
> +		case 0x0a:

case 0xa, no need for extra zeroes I guess.

David

[...]
