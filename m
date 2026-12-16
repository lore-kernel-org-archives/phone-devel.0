Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439182;
	b=0ttK9iKjlOxca6/ee5VegSWxhvVbJy+H5EvKzNgn9o+0Byyu94lc4DkKwgBEvaoGWIQ9
	 BYuWS4UKenoV1tswzKp8kz8X4BtRcr1jaa4R271SM+VysMbsf0KtYlKc2+WwrFWvrEz3P
	 YpXWV99WRtk5NdWRBTW5FLvaZo83wR/gs8D9aF628viV5vhFWtdOKj5obByL48mh8y2Ev
	 cfxJhUTpV8uyync7d8BN7spPCCICbPmbpgiTIzIY5bbWJa+sKWkiagpfq26mUxt3j44ou
	 9WWAiq2JydXyIsrzt8B8rknha6YLXAeG1Dqn3Nrwuu6LHViqEO4bkeCcHgOvJB+PbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=hM6RWm/x8uiQVM+09rpbGPlfLH+1teb/Ue+pUdNJHP0=;
	b=vdTsotmLcvKKB5ZwNflvGHK55U7zN+MzPCHbwvwbvTMyYXYxCT9QiLNj7kIuW1LNRhnx
	 iOPXqOWnG/Shsp8AV5AkRb9cPjJSQWhvVIApQJNTDZITW9JesocoKVOSOvze7OoYB3tBJ
	 KRFJsX5U/Stf6LSk7NWKF45CwQG5Rbuy6Jk0zWt1BSJ6CzARpnao/S4P1/GGtZwTGRbUD
	 ZlxYpd6Q2vuZujkTgVhJpKBNGFhvVcXp9HbH8XRSuQ0x5KZx6670dWqnAAhaGVE4LLh/V
	 K6oqywZL4Gbc1rNEZ2GjmquoJ0jUwUl4Ooke5nEmpIduVmY7EUi6eu3QFLD7gGytJMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WCXh/yQD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA52606A31D;
	Wed, 16 Dec 2026 16:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCXh/yQD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDDC1F00936;
	Wed, 16 Dec 2026 16:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439181;
	bh=hM6RWm/x8uiQVM+09rpbGPlfLH+1teb/Ue+pUdNJHP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WCXh/yQDVb6PQ4DXtmbBmqOXfOmSm/IKcmtjVGzdRcixQB8tANRSYt3jqUGQ9/KAn
	 aJqN4BPF8LRM0SIoKGIM7+WV/broY6aZDll4744vcXvXkFDkmQwUvYhZdUHza8fv+V
	 b08vUFMewdl1n+F1byodFzfjsFHJjEZBO6HTZg/u+ZtOamXzAqZos6tM+wLx2WGxuM
	 14UQqpXPCCTx7x7EYCygzb+LCor3/PcPvb5FpwIKGeEGCstPyEFVJEOi3R9Lnq4c3g
	 e7ZJudAdqb391s/apxAwQJ46OwMqED9P1aulc+zL1eG64KKa37Vqsz/IhHr4HfcQ+O
	 +ffAimYG+EO9A==
Date: Wed, 16 Dec 2026 16:39:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: venkat.yadlapati@yahoo.com, Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
Message-ID: <3c3f28b6-5f2c-4fbf-b1aa-f1b034c993df@sirena.org.uk>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
 <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="U4JuYZuPZ6sVjgbG"
Content-Disposition: inline
In-Reply-To: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
X-Cookie: Auction:


--U4JuYZuPZ6sVjgbG
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 01:37:39AM +0900, Akari Tsuyukusa wrote:
> On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay

> > +config SND_SOC_MT6983_SOUND
> > +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker =
amplifiers"

> Does the MT6983 sound hardware itself really depend on the MT6338 and TFA=
98xx?
> These are external, board-specific components, and I don't think the
> MT6983 audio hardware block or driver inherently depends on either of the=
m.
> I think the patches for each driver should be sent as separate series,
> and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA986=
5.

This *is* a board specific driver.

--U4JuYZuPZ6sVjgbG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsivsAACgkQJNaLcl1U
h9CnyggAgX0FTPXJmQDiYMDnbX62F9CLN7k9e78PQwk5BheHSsQXeNsDgcI7G/YS
5XyRN6jc3H2a110q2OMyC2j5X9kTAmcu4Poi2tk/nXYf/X25Y+lIjjfpXEdh01/8
XuD0yO7OjVm6nlKncl7D1QjzAw1Xem3PKdRNLZn1Uwvh5GOqWCfUY5KHT74EtC4j
yzCVemMZopm7kudrqToxTMEdUD8g0/rnkv7991lctaRn42OsmkpX6mHExMRBPEQ2
6xbajNmIQrH1tsUnPwOwtX/LAwBD4mSntHDSnl5hFnNl3Vukv+JJD8XZQDlvgZvq
42XTQv+BJPTD0IIBznCWIRr1928MHA==
=bWsn
-----END PGP SIGNATURE-----

--U4JuYZuPZ6sVjgbG--
