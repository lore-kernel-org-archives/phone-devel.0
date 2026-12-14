Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248420;
	b=3D4em00Ah3aj5CCx5DNSyJzQXFLO6fjBs/Ikm69Er024aSk00Ht7bGeuvhFGZQ9gOweS
	 tlWQ75nUn+J52DmOYzmMhWiZIGxbiq5UzbPcWONdatd1ahJTKv4a0ZmcZ3qHFpmDN5/h5
	 xc68KUiM6oUBpdaRc+d1/c42ZkKEihFdRo9EU9ZkllAKsxw6QZIgqExITXbUmdFDBssEN
	 NTbHxcnDF7G1SZm3qBjql0fwBOQIPZuQ0yYyeypjb2sVATmvqBqNNW+fIHTSHiegjQUCu
	 Ch6XxMDNR78k1WsUjLlQqSuY7N8cgYAUtf8LryitnzeftrVdGaALHgDRXNMa3XjrfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=HZI6cI7YJczVvq6744zoa0xXd2CHQa7I1IlcV03LwIw=;
	b=RT2eeOtfAYymUjo3tqkOpJQHJAhbWQjfxDth8sysmZl7HXekxonj6/rmTp79Cil/jD23
	 E6fEd8DqnZvCujYvzS96Qt/Elc8GJXV2kBpXQl5NTlVc7s8IZ2DnF8zZVrSQSlLjrWOK/
	 odk1hdkPVMI24cYYgZ0sftzDhG5qjdxQAtZRmvK3zINJH5HvLfRXynmH7IC3jyF6CmOTf
	 ueEVvvHLuywjrsuIhj9WGIL0NMqyo2Y59KSsLb/8mTVsxm6jnN28HCqQV8tKQK+LQSeCK
	 VtRVhUQtMY8E1IpasU4GRAdu6AgvldLhENJGC2xRw+HhGJFJmmY5yNNT1e+iLgbBsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVZ0If3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E536606A327;
	Mon, 14 Dec 2026 11:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVZ0If3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8180F1F00936;
	Mon, 14 Dec 2026 11:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248419;
	bh=HZI6cI7YJczVvq6744zoa0xXd2CHQa7I1IlcV03LwIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NVZ0If3hycUT9rqLBvgOLHaHfVLloh1uFjlqBe7lPSRQ2mmsWO9xcILM3Jx+ECEHU
	 Rk+AAerGyRbA2Cp8Ydyif4zV6yuuwkkvgREi1dMh4b5Epsaw3hWqBsIIgOds7J0iHi
	 amfQPa4Zk8XIhHIajckpoF3z5Of2hGTkVazPFdZmeSPiCmc530AWHvMv9McjHM7COv
	 +SwvHbu4mNWcPJkqxCNul5NBhazFZZAH1fTAE9fXFg0JhVFzBRNbp3pa0R4Lo1zAn3
	 WJzp3c+s0+y0E4Y2QsBOhVFlmMgEKEMSKQw4sImrPf3kz2XVtacTRFmhobdjE8LMzV
	 jyUKB6E/vC58g==
Date: Mon, 14 Dec 2026 11:40:13 +0000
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
Subject: Re: [PATCH 01/11] dt-bindings: sound: mt8192-afe-pcm: Add MT6983
Message-ID: <bcbf23f7-3da2-43f6-b0fc-535441217ceb@sirena.org.uk>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="3gi+vFJO46MIjYal"
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
X-Cookie: You buttered your bread, now lie in it.


--3gi+vFJO46MIjYal
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 02:04:45PM +0530, Venkat Yadlapati via B4 Relay wro=
te:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The AFE of the MT6983 (Dimensity 9000) is close to the MT8192 one. It
> has no audiosys reset, its bus DCM isn't controlled in infracfg, and it
> has no infracfg audio clocks.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--3gi+vFJO46MIjYal
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf1ZwACgkQJNaLcl1U
h9Bbwgf/Yx7fX5vVxY9lzJ7W6ML+jkDIAE3Nb52vNpxN5nivmBdKXr6iGf7hyh51
kUgbtpDnCswtKJrQ0nOihlh2IUUtkGLWNxH32n6V0eznXYNaqu8ratNkGQkE/grW
oi4U8I0mZAFCcUGQ2tQ8HTRqPIfulMtDuTwVXO396L/eQ28ptdtYo6GE3CmzX5nb
KZ0/gfmojxNa8pv81C+f0qmONU6zPywcRynY1+rvVUrcUUc63HrWLsi8zHI/iMHp
Cbq2wQRr2cEyIf3kIRv5K6UHVckF++72l9h3vFTonLsj0d+mLadt68+7lmGofzBE
bly2rs5wVOhq0zXW02jfk8bZp1TVDQ==
=VVN8
-----END PGP SIGNATURE-----

--3gi+vFJO46MIjYal--
