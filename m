Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576891;
	b=C7E1EN5Qzz3RUDOrxVQmnp93l8dS5qMHrn+ud/tnC87wC86uPBpMDB6ToEjXlz9EtXn2
	 1WV8OGGxGL7pmdCXiXESg7X66Gxq6jgJiAHtD/ocLm4T6I9bsd+fej1C0KdKih10dEoyG
	 OuPuEZcX/QPfHEpvb6QSOJvKkAmHy6xNbUimREqukLWYn7zSu761AdI+OAhSU9M2NfvmL
	 Z3q6ga0T8Tz8nIPPJOPthbRsgMnf99v2HnuFWohUpqfna6jRAnrwCid3uN/dJsYVmzVZW
	 z63+UxZR1IyLofkGSchwRSHkuw1Eigc2U5A378rt5dP7zL9gUWEfugx3RN0H8ZijW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2IW4gLd9Ja2L+edmM5Etm2uDLV2hQ7fVatB/DadhOTk=;
	b=UNjMJYNauK1tlTe2JmCNexa2vH8kEUeq5CxBHb0Y4Gtr2jAI1qvu0XAykkH7UXKbAy/Z
	 K4hVaTboZ4CQ2fvKk97ly66LeYBPwzzFKERLJ3ARs/bBSSNtmKClQgOSFqFsM+QBVc/G+
	 PVbGi9juZCSMPdNg9jI3OXvaAAjLfW8ck0PEZHj67AtHVOF93fy7OD9fLqfn8wMAKkfAM
	 gBHaSuR75SHf/PtHy40N16PGhczPm+5hZwYOrPJciSGHRGklhb8ffrPNQbscEgPkxPc+x
	 Yt7NChCxz1LEBDJsJ7rBRZkyK0oqrYAFwwLlll2bvteXH/zX1K5lfwNQH2fjN9rG9BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K2/ceE4t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E00F606A339;
	Fri, 18 Dec 2026 06:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2/ceE4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775241F000DB;
	Fri, 18 Dec 2026 06:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576891;
	bh=2IW4gLd9Ja2L+edmM5Etm2uDLV2hQ7fVatB/DadhOTk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K2/ceE4tpi18A4ZyhsPbhc/5DuKXl3BOWvh+mbfuyVL7NzaG5T0lxccVtOA5JfLLY
	 r8owX4W+3dLaMhb9NPrDBgTeaJHaTBnoPnSC1aqH0j5FcIMOkKdQI/oA4VaBWC+r5r
	 Ls2DCXmWqyKb/EmjnTQZyGQtoPEWoQDfqyaRY4EMiES3FGepaQju0pERzE7P/1XYvA
	 fA8lMn+3gcTBA1aOP3id1XXVg9nJjTMRRt9tlEgeFsF0iIsqrklj6khMhkPCMIFw6L
	 U9z0+kamtmamkmbqQRqgQHV5UvPnAgQh0Q+StmnwF4fHdZjmV3VcoZcYxTrVJXpfJN
	 IY+nS6Cg551Rg==
Date: Fri, 18 Dec 2026 07:54:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>, Rob Herring <robh@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Shane Chien <shane.chien@mediatek.com>, 
	phone-devel@vger.kernel.org, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Takashi Iwai <tiwai@suse.com>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 08/16] ASoC: dt-bindings: Add MediaTek MT6983 sound
 card
Message-ID: <20261218-honored-nightingale-of-opportunity-68e0a4@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-8-d756b6ec56c3@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-aries-audio-v3-8-d756b6ec56c3@yahoo.com>


On Thu, 17 Dec 2026 02:30:17 +0530, Venkat Yadlapati wrote:
> Add the sound card of MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output and analog microphones on an
> MT6338 codec.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/sound/mediatek,mt6983-sound.yaml      | 109 +++++++++++++++++++++
>  1 file changed, 109 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




