Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253252;
	b=GNIxm3IwBQ67uY/g5U6D4lPcSPxD32c0dC3ZQqmiRmLFzjofImqSC146lfYN2egVbuoY
	 ofChzGP3e+rD3uFlmWulBVG2QWup9FMQsFDhBq5XqhyMQhWK2S306W1ZrjLixHqWNzLH0
	 c+EORFgyy1tchxc+sfRpdTpzbSkSMUMHYGlxuOAhwzcWbuJ/TDaIP8+DKJCaVqvZX4joD
	 tKL3+jhW/2AfwYPwhiFcUSgWHaxSVtdL5PjnrEYFGF29aQ9cdPiKPgHtnoUQ7keyK/AzE
	 PD8yikKdUWouZKAtA8xDg4JAazKeCPncHCABM76C1HHnwLzJHSXZOVW2VuZXq+kcseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253252;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=WCtF7+QIKMX/OEfjJ/EI9t1yJ9/PUIRL963QkuSgMtE=;
	b=CmnuLo5VLnZEiJWffv3dO9yi6z8g/lS9/TdJF1i6tWVT75/v/7rJZsBR7BK6/Yzsqxd+
	 uYXpgZ4XSGVbF8IfH4FGHSXjfvXOS2rsMPE4s9at114Ru83RyDiDJaQLAfYilI3upHDNb
	 opWLtrjANuM3or+wdn0XyVaDODcoyo+bwHJUuO2ZT/QrakEhZqwa4H6mWNDUtiLZNm1cy
	 WG+9MBSlerejLmsR+T8sol+Ycex5H7ARUDIeEp+x/OylywmveUKSsTi83UDH2T3JN1lJ2
	 mRnJiHVqLlmwYqv6CoaV/B9mcx91hSIvynawOyMHczxWa55I6RACbZTPoUP7W++oQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBI1vfZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3390606A31D;
	Mon, 14 Dec 2026 13:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBI1vfZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D2E1F00936;
	Mon, 14 Dec 2026 13:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253251;
	bh=WCtF7+QIKMX/OEfjJ/EI9t1yJ9/PUIRL963QkuSgMtE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBI1vfZli9VoXKCAo95zv8eovAukA9Kf6Tf1OcR5EQCsVy5Ov5+H3Yd1sXLZPwVrT
	 mzWaiXRcXPnhFmagfSMyRgSxiMierOMxCp481BmdpZmMKtnyQF6CzZTnDTRf4bq9qk
	 WGSUMM/OFO/sqZjkgHg1ecm9hgcQKXlbqZ+NyG7CKCTKHJrWGNwOzE//XQbyf3hRbf
	 nGe/fmc0IsbrxByLgG/5TWT6l1IzZRXMe/f64EeeH432NrwpAc1Dm4sre04aH/k7S2
	 iHenpPyz1eAI5yMk/qSK2zjaArNiJ/A2zylWeRRNV6AT4rsy035muD3PEklt5vuUsT
	 2Iz9s18whvZOQ==
Date: Mon, 14 Dec 2026 13:00:45 +0000
From: Mark Brown <broonie@kernel.org>
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 00/11] ASoC: mediatek: Add MT6983 audio
Message-ID: <140eab7e-5d69-468e-9216-a0c86bcd671e@sirena.org.uk>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="VwPeQZtk5Wal3/fn"
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
X-Cookie: You buttered your bread, now lie in it.


--VwPeQZtk5Wal3/fn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:44PM +0530, Venkat Yadlapati via B4 Relay wrote:
> Audio for the MediaTek MT6983 (Dimensity 9000), on the OnePlus Pad: four
> TFA9874 speaker amplifiers on the enhanced TDM output, and the analog
> microphone through the MT6338 codec over MTKAIF.

This doesn't apply against current code, please check and resend.

--VwPeQZtk5Wal3/fn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf6HwACgkQJNaLcl1U
h9DbyQf+MnuP6JnvU1aUkFnDTAEQlstEc5eZEM83DvIdvoZNzB9q6rACPKJXebGj
NfEX9JWpb71Csetcm16isiDLovjth1ycDWv3CutTyHvkkXwh6PI5m7Llih071Mun
/lNb81zd0M9YljondvCiiTlU+7MEZ6+IskR0c5zHzL9B+TB6rsYl+bQnMkvIIHin
J1fRGXbu1tqwp8pUOGBwaEK7FJT6mhctPzRRRrh1p0eBrGzcoKoMqH0v8SkVR1V8
NtTGepex2ybuslwgZSPXc4mp+2mGxuNgp/0JbcVjpY/ARKN9IBPtDpL5lSBNB6Cn
LJnO2z8YZUFf16Z8n1kWA/llonnZUA==
=Cqc+
-----END PGP SIGNATURE-----

--VwPeQZtk5Wal3/fn--
