Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438576;
	b=iOf+nHHKHFRsg4+dkb5drLFhzfcenc4FWDt21IPqCXK038gevMtfV8+E+gjGR3+qbOxY
	 2q5X0m6nVy7nJGhrNvJZcXCBIJl4vV+XDtTAVOKvVifEyA6egP2QYbJqxwJKGUqeH/iSM
	 5qSTkgobKij/N75TY0Ok8cYvXZ8AsDi3ezlaRJRS8bOLwGWRCeQLGPA/p7n4O+wduPwcd
	 LIij18BZETAi706mRUxYrx2nOi/T7bjhpPofswo1jGB+DTRWHSx38Ygy71PUtrTr4asyP
	 D7iJMx0DyOCXw1pn8I9VBHGIdKtLQCH76fyVYk7hOD0mPgoJdybjDiSCUXYcagz9XPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=BMOVf1BStWh2rKUXuzOdp1WXwgS+Ji91v8Yo4guTLOQ=;
	b=DfhQTVU591oFuehIV9ucTOhbocGgQJq2kEo427CYOeZu3vtwe2w97dKPwCr89v9SyVcP
	 b0D61+NEhDRY3Mp4yKswQzqOW5h6aPhH8o3d3LnsVRZLhJyXLRmHtPn7xO3MrgOc3DqNN
	 CabTBwlb9hWvHQDTDCW06golWvSk7PyONj23Vr/zWJHBMoljn7JrIl4Hj4HuxnV5kpJD2
	 1Y/lO1e9Z/tB+SRc2eqgjGOjkDyanHeWAurFABfDUG0kQDiyNxarH7V5smVTYWqUjSJDB
	 a6qAIqrCj7yDqObrqhwsEe/5Xy8ewIA8HTxKXU9brPXGvlvixNh3jm61NiXUXC/dtrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frZsn0er;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9FD606A327;
	Wed, 16 Dec 2026 16:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frZsn0er
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9291C1F00936;
	Wed, 16 Dec 2026 16:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438576;
	bh=BMOVf1BStWh2rKUXuzOdp1WXwgS+Ji91v8Yo4guTLOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=frZsn0erqGiLn3q9PA+5hixSOK+lKLmKXayyZb+j2b5lutaePp/f2x9EjIuIO9b0W
	 xjIMu6zhli72hj5xfy3PjzfYeNH67YoXPaBu2GhcLa1CV9zVSail9adq7wAiU1MO5Z
	 iKUuevkL5A3s5R7RN90idWuHjQxMpFoZ3vJUBsAnZ4QVatZ6jdFQ3JBaRQBx/yc+83
	 8DyNV2Z2bmx0fpjapjdnv0+iQlxjwQHxfK2fJ3zlhcChLYD2eM6HvvDrQZgOtGMC/r
	 pOORCQvJ7zuCHn9Oq8Fi2fBfOq89ZHZcbeIGcmNQMcq4jHa+ATOPXV7goaGN8Ga6UT
	 u1naQUvgakiTw==
Date: Wed, 16 Dec 2026 16:29:30 +0000
From: Mark Brown <broonie@kernel.org>
To: David Heidelberg <david@ixit.cz>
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
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v2 13/14] ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
Message-ID: <4f4210fc-1003-455a-8059-c9130548a47d@sirena.org.uk>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-13-1bfa21fab238@yahoo.com>
 <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="ZvcnNC85MEOd8B+t"
Content-Disposition: inline
In-Reply-To: <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
X-Cookie: Auction:


--ZvcnNC85MEOd8B+t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:22:39PM +0100, David Heidelberg wrote:
> On 16/12/2026 17:02, Venkat Yadlapati via B4 Relay wrote:
> > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >=20
> > The TFA9873 and TFA9874 are of the same family as the TFA9865 and share
> > its control registers, but have no fixed initialization sequence. The

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--ZvcnNC85MEOd8B+t
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsivGkACgkQJNaLcl1U
h9BKsAf/aT3Zhr5hTLGs2gjBQMKVAP61wPJR7ME7WKznFJUftLdP2jyAFxTB1uHv
gA0JJ9AuUIJBTzr3bSMCM7A/GqO2DhnB2m/AdDaafb1pCuOuPuqEFJSdcsccoyck
Ke6agGr1lOXixc3l7gHlnyx7jSllmMvfwArgjxeJjD6YcT6udnk3Bj1Yah1/+RCo
8Z3K54Rq539VxFyWXpzi3V0jOKfJGIvJHK0wAbWOxefHwB5LV11lnbTQhgEtL+2M
tXbUuh4n9JKhJVC2PaSPtI1V6ZNre9IQAh8hlSPTtflXTS3kaHGtMFypDqUdG/S0
k/Rv3CFSHlcFJqkkd0MtC/fQhjcChA==
=BELX
-----END PGP SIGNATURE-----

--ZvcnNC85MEOd8B+t--
