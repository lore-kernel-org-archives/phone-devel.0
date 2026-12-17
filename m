Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520770;
	b=v8yC3v1ughzjS+dmW4OiR2vPyhd73h/XXkus6ReObZYSbf4gD7aeySJ/rhsU4J4e4s3E
	 PT9U2fTV/RSQ0S/ajju+6Jv/KT0/SU7JSJEKuqTtmMRR6Qi0VIRwbHqOe09ThZkT/D4Zr
	 7Vt8NdhJd2feVSsCYBj0dn+980E0G+9TqJU0ZDk1ul6VM/RWt1oU5u9GA0zK4Kp6eIo7w
	 rM5yPquvAi+y4Xa5wykUH/mYgkqHFgABxUPwSl2QTeBrikO+MrfN6G24SuqlKrnpSXDL4
	 wOY/vvfq3pYO+Fh7dLZmcTqqMAH+vE2IFhxoufin1boWW74VMSxXkFcDU1u1Y9baxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520770;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=O/39WhtgIUPIKhMVmN5HBkv0WcxUbSn53+afeef2Pp4=;
	b=qYnJeXUJeuSLgGrRIE0AZcDfYkmZq/zNRBS1a/dxGGAYkwXdhmd9GkbWDFvlq3rzyw1Z
	 vj9MtDWvon6ADK59Oa9fcUHlYyZxumcMvxmSE6Ow2u9S9mQYCdW6NYOncuicNUTE3Ee0p
	 vaPpG1EbP299iBWNusVMA3AMESEpdFoWsn67WH7YAQxGlvGJ7mtqQgozTqOpuBMJfc8Ty
	 AbAgVNvxoxVabCisgsFSI/C/dMiL33SYf2iYiP69mew9OIKbZKcnMUmbc328sWiOtbU6X
	 aN0HnttGjXa69EL8wW58cPOyvoA830YOoNmf80S7j/SEOR27+wkqTNbltHqqPNtXUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf48TwsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E83606A31D;
	Thu, 17 Dec 2026 15:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf48TwsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78071F000D9;
	Thu, 17 Dec 2026 15:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520769;
	bh=O/39WhtgIUPIKhMVmN5HBkv0WcxUbSn53+afeef2Pp4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nf48TwsD5/mFFSvgQe+2UY/EvHLBj49zC99jkWNzRJfTtJEuUspHiLSN0zJIKkh+m
	 zIBSfVV89nnjvCqarj/20By9objG4OKkbRXhxcPS727FDIbYN6wSnAzaYyjRL9SECp
	 iBwGe2aufg26OLGDyvo0pPaVdH/rNBVaBu2hSNlkOYgdlsWWAeh+WDmhs8rpKEv+V1
	 Fufdk8j4nEqN9y3LjBykhqLtAS4BN8hTboaZM4b/eZGiM2fe2gUTr20l9Ye2PFeDXs
	 /1vw2KZG+VT1MX0F/P35hsVeRfLEuxpzSZoCoJXEq0/fpE21yo0YOnnW/7OAiouH/0
	 cirOOnpPlxqAQ==
Date: Thu, 17 Dec 2026 15:19:22 +0000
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
Message-ID: <a519d763-dc53-4361-ae31-5fd00d7d1e28@sirena.org.uk>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-13-1bfa21fab238@yahoo.com>
 <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
 <4f4210fc-1003-455a-8059-c9130548a47d@sirena.org.uk>
 <5afc7510-0632-4524-8345-61b380f55f44@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="f7BETzq9hka9Vaky"
Content-Disposition: inline
In-Reply-To: <5afc7510-0632-4524-8345-61b380f55f44@ixit.cz>
X-Cookie: You are magnetic in your bearing.


--f7BETzq9hka9Vaky
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 07:56:00PM +0100, David Heidelberg wrote:
> On 16/12/2026 17:29, Mark Brown wrote:

> > Please delete unneeded context from mails when replying.  Doing this
> > makes it much easier to find your reply in the message, helping ensure
> > it won't be missed by people scrolling through the irrelevant quoted
> > material.

> I did. Maybe not all of it, but partly I did.

No, for example you didn't comment on the Kconfig at all but you left
all the changes in Kconfig in the context.  There were also well over a
hundred lines including quite a few entire functions between your
comment on tfa9873_parse_container() and whatever was before it.

> I think this is second time I'm receiving this, and I would suggest
> proposing actionable solution to this than removing of hundreds of line by
> hand (as I do now).

That is exactly what you should be doing, yes.  Some judgement is
required.

> Maybe we could use Forgejo/Gitlab or another solution, which doesn't, by
> default, suggest to sent in a reply all hunk?

No, this has been discussed countless times before.

> Or do you have some good plugin for Thunderbird to handle this, instead of
> manually deleting part I reply to?

I'd expect that just selecting text as you read through the mail should
work well, it seems to for me.  I'd guess some LLM thing might be able
to do an OK job, though there's obvious risks with that approach?

--f7BETzq9hka9Vaky
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj/XoACgkQJNaLcl1U
h9DcNQf/WH6gMZ7QTnR/knTiZShByc7IvIKwyH6LBR+Z2HH9lE+xQ1Ow2Ahk/RZl
LvDgR/1tQv7mdAekhnZhMQyVDBG6ZJd93Hu09S9dfgvQLHipvOBXDjkjKBT7ufqi
wl0NW+6zJ7VhBmxDKfNWPNDjVp1oST7A0q19gt2d6GCHn10Qp6tulhE6kPaybFef
4F6AJZ4Iq8WpXKrziXH7jFraSLc9BABxdTha1W52riWKge00Wvf9hIZHnogz+Vmd
e43CD3+qhIG80YOGpL7TK+d7goTOYb2ZH/qXHqnFhFJ23THKomNcwBDaYfiC102+
rEUn+ZsmFFPEg1xrx+lqgjtxolcjVA==
=R47A
-----END PGP SIGNATURE-----

--f7BETzq9hka9Vaky--
