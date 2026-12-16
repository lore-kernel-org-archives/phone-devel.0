Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.241.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441053;
	b=0EpeYa5cSLOLgWQfELtnHjIbE8/7cCzf5Gk7QgM/vlTPiuXRndQZRov0RhtjF/9yab1m
	 yyC74qlJs22nXJY6QSm7Cz3gfc5uKTMc3jzMwLS96zQEArtFQjFoBEM6EvJcK+zLBgEEO
	 oLtl1GlLl+cP5c4OjFONfdufa64AMe7qtd+lnwWKG/fhQgzn/WiqDoMHSC3k1WJaY1qyO
	 81HPEW4F7935yzxtDKf2PYx/DUZo428pUk28+bNzQlB2jG0uzkw3e8dcj8ZL+CYKMaMdW
	 3BisyjsRg3VJt/B+JpvLElkPqzDe8zeTEpQYJxTxfa7xdmTm+0G+ofS/9qAv1tmqijQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441053;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MwCCH3Ml54SiXm8u/VQK6FwYDT9i/Upn64JNP5FtEIw=;
	b=a1+1yOPsjHUbT377IhmovY4taoBzGQEOyx+ZHcnCi1sD/LuRhk2pIjRzlyCpKZQfzJGQ
	 yPnOxPn38gLCl3cnqaY/BJt9SHM+1CZVUmVKJvkH3/YFyeQ8zLJWkrO7OP0nOn3TFs6BG
	 6N29WzamWZz/XGf5hkrNHwWMdoOiKecPh+Zx8UhflFvEoT2xrO48qNnCKRhaUv37VzR7x
	 EV9kLIsfe/6MZjGySeMn40/pFp1aMtznEyx25b00AVICJQeFqOCFcj/56irWWQVLTxajN
	 cVnFj+zBMHBTdTr2SvBT4ZSl2EikkmE8QuoSXyXofnUrpt0Bf3D8khNHUWCiNnxZTsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KV3EhK9Z;
	arc=none smtp.remote-ip=106.10.241.83
Received: from sonic305-20.consmr.mail.sg3.yahoo.com (sonic305-20.consmr.mail.sg3.yahoo.com [106.10.241.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7CF606A320
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7CF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KV3EhK9Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797441050; bh=MwCCH3Ml54SiXm8u/VQK6FwYDT9i/Upn64JNP5FtEIw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=KV3EhK9Za1kOhaqscJuwsB8rgvOuXEyij5nz68jNTto1ezo1k3/rMdaGd2PwaZMA/xzslJxrebt
 1mMpDEXG3TvMIflhX57RbvQWGRA1xmNV2cj7t5CUR7Y36z5+eDFBfz6npsrZKL27l3OSsT2Cypg/q
 IGt8EbzSZvQC6ichxznjVDHb05Elk7o4CuIX6jtMwFipiHMKjJjdALkwUz388pSYXUnEERGC0hRds
 nhbpNIo1vCVEwUGVAfRaqqxXdEAcKr+nA/L6wGH9rMnC25b6RsQMObekVH651bEhIWCHpfnWxWO5f
 uSx3O9dnpUeUKdIzOfDRytqIIXfXx9dFj0zw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797441050; bh=faRV96mo9GsAYaQnSpEQGo9Eg7VLnVzyacC6GDoHec+=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=L8aWmlSU6Gx16PhCaCX0wP84MSB
 nAi9bS2iRjQo2+YXsjU+8r0VyGoVh2iU82WXTZvvZVs/wNqb8fN15HHpgF0i/5KnJOIkloz0qlEfM
 5Yo0nt7/BOmQB5xcbaxWnY8GWYEK+KAZqiVeGQ6yB3OXsdG0hEf2l73eH7F7rOBe/RraWs31HNwzs
 DavjkqlhGt7iOERdv2n3w4domyWoOOipeKepEjOhE4hM6XIKwPO4qxVkgjconkLMLbVoe8kaR15ud
 UhViQkGwFkz0eeQhKV4fSAuBDGgYoX9zy8xoyNZWE5JL9YEX+fT8EB4Mazdn4Wf780px9XB7Qowlr
 69G/0hg==
X-YMail-OSG: 99hjM5AVM1lTbAC6ZRSfqnAwY1SB2hAxCmOEqHUavNSFAMmilzHmbWKiq.RRUNi
 RtsszR19JhsUENYupj.ixLsjsyprkxOMGgnIVl6zbvwBfqGvyzLRFnbmq3opqqG3jSWcFZnTVNkB
 WGXMaWESnMJ7ADJuiCU9QxxQu5HFakVyp4iHKAsRM6gDgaYEsIo5ginFixyqAmQ1DHKXfWNS0p8h
 7d2Tq.Z4SNUX_xY8ZkOlXcxnouUFRf6hviBJ0oASMmKuwJ.rFzlTiIntSneazAMhYc5.1sr6BjQF
 h53mmfqccvF.LyhAGS.ypvguo8YVTOSzq7dnBr965zXXRK8AOEIPTF7RF1DDLW0yMZhLt82c_JUY
 7JNN3EPWpuqRq6Y61xfcAEJGJzqjmwyKnZ.fULQ8Q82iNwcSMEV0BspeSm8jYyrDzYMNf_O588.U
 QlA2BlRzMqkvjnrjIYguyaiAcVEh3hmT3LI_HveLLE1C4NBMu7kk.TfI6oJ1uZS6p0z4McENeMHm
 TBJUB7.srM0WIe9wUL6X9dYuxWpVS_cVyNy8VHeUa2jgpy0YevKyJotK4wlSvfkv_KZjRgSnaYiP
 zAVzpvlJ9HZMlEEwyWR1Qgg5.sKpkf3ljMNFI7y3Jt7GWTZEoq966UB_jAdg3HmNxx06m5yNAaAj
 oJd8W_7XBIKqK0zF7JeXG6.yz3QjiKwHaBqNrGpl27M4ax1JwoYppfE.lnZVlEVmF4XBFk30RGGU
 Nej3uRFBNnPygn0vKyD6bXBAe3UIS5lMkRlQ05qixIqi8ShYGAp.9IlrwJ8v27kO81qbNvLDXfXn
 dBSEWCYS8PUbnqtRhpg246gJ2TorPHRoou230NRaaxxCblCtpkdKVFENOBgKZGP7mPH1LmEgR2EY
 DwmkHasaGyuYjRRh.fYlCJOTMXYkzvYhrtSgtCilCavI66OmOy0lCwfH4iET_yxEwormufJYlSBJ
 dXdp5H3uObYBqLdB6EPbbAVV4XAtYA4nYj._irfiJFZ8CXJD2aiKfmGofRcXb0Hs7U5DcVIni_JD
 9AFEK69feNM2hiD4uMxo3BpsBPd5f5MrhvU6t_jaxD8sumZ3s9sNmUh03lmCxqno5u2.M0XGddzf
 Tr1Cp05ygjfiLwiVxawV8Ehqas.MYOTMezYOpDREaBmuhdHdoJOc_er.sIeWQTJApUMyELGolHdG
 3buU32C_9Nukfd3w2tsjeqDDe8YUVyYKcOF6sj6bAAmhME2Kmdvzd_o6Fma5mS.RAfKBSGSIDNMZ
 AvtETbEbLer0W93b4NqzPmC90rVmm5Plpi.W9L3H1FVf7WA8_1xew4ZWB4KNrHxw22HP3at.OBOS
 1tsm1gCHKwP81PBJzG64xpCBlwYdTVs4rlc1hWmZ3WZ1kKMdmSZ4VPBFOIjjm6HKSETKXtnNILWD
 8OgcJUahr4D3pmYXMPU0RfQ.eJFiccy3umkOMr9K0k8uvwl9xu16O.4gOFPkAFuKQgXWNRyCZaQi
 aIO6pal00NO4qKeIjFu0iWadctuCZwfqHgE4CrUGBzS2R8H3gFelaQtUzVoD1B2Wnp_F_9znjmL_
 uF5E4BUtYgUBo5f4tMN9_y5CIl0tYN5kqUbX5Wn_WK1pk5QkTlsrUJtV9SCLHn7bhdyHG6PCbSY9
 NUennnVMQsWHD1F8AUcGz4dMalXmhWBhpzCaRDI8.mdK3yv8QNkjxBN0rhYN8H0kMCx2liCtpnjc
 ohOJuYhaX3TIIO_MSaDivGtg_qv6V5wnTrzwG9Sks94bjYk7cS1nPUrxAwmaT1sm9dLPBVm1V5le
 cyiQ3xlYDEVW_2140FMhj9blhQD7ooFX1ew5YZlyLiUh7I4YhloNMFfwFyp3cPrC4dn868JMStPn
 FwQpThQurzYiMB2SL6yd4cRgWwl5lb4V_gHniJJKlLQnO8zABw0Vhcx2sFLbxs45QtYMeK6qxS0R
 gh9oY3e4SQ8yOrG95dMA0vjxcKqdfPLOqbKfj1kT9woNiShecL3.P5YJeGDZ2ci7A9h97PB63IMD
 fvIYJ8Kd.OR2jGx1_QGyaEqMNJ3eVFD8kp_tpwL1khgy5r.b8s3InvXn_4IauXNaFopBkoBTSxc9
 uOWtYncUnKf6cZWkLFBzQObX5.eU09aU9y85Gm_wakTbqAbSKf80ft3fOxXZiX9FR1bjigxuYfaJ
 IWv1hbeQFO67HF4m4cV8jXhPkKQjABp4.KqS295IfL9QtwtM0VzsGqXAXhpsIT8Bls8LBKeEVeg6
 jv2osxgRKBDJbMLGsYWBELJY-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 8586d0de-a8e4-44b3-ad1f-ebde32dc816b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 17:10:50 +0000
Received: by hermes--production-bf1-8768df57c-qx9wx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 5545aea31fe5f24d82a9042cfa936d13;
          Wed, 16 Dec 2026 17:10:46 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: David Heidelberg <david@ixit.cz>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v2 13/14] ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
Date: Wed, 16 Dec 2026 22:40:34 +0530
Message-ID: <20261216171035.337836-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-13-1bfa21fab238@yahoo.com> <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi David,

On Wed, Dec 16, 2026 at 05:22:39PM +0100, David Heidelberg wrote:
> Do not list names here. Just say TFA1 here (or group of the codecs), if you
> don't everyone who adds additiona TFA98xx something will update it.

Agreed. v3 says "NXP TFA98xx mono class-D speaker amplifiers without a
DSP" in the header and the module description. These chips aren't TFA1
(that's tfa989x), so I named them by what the driver covers.

> use C99 where suitable please

Done in v3.

> Two inherited for cycles, would it make sense to call it a function here?

Yes, the profile lookup is its own function in v3.

> Looking more and more at it, the tfa9865 could be renamed to tfa98xx or
> something like that. IMHO unpleasant to read, but maybe it's just my OCD...

I'd rather keep tfa9865: the driver, its Kconfig symbol and module are
already applied under that name, and tfa98xx is the name of your RFC
driver, so the two would collide if it goes in.

> case 0xa, no need for extra zeroes I guess.

Done.

Thanks for the review!

Venkat
