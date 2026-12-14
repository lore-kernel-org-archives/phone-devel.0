Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240617;
	b=dAXrsHh6clHJXyQJG0Kg7c+XXrP2eKBiqxhI3uYHYmHLJslNTlttz3tBrX+d0cwXsY/0
	 mj7+aK8X+2jXgOXYJFCZXch+aT/AhRymiJpBR8903crl7slM4JLcuVM0v77C3DHmeCFa4
	 SToQf8CGCWMsl+TWj5KvJjHyI+m/MiDssZxg8S2kVWk1yCyO+2YwzAAKJOIj/H+U2WBxe
	 imiVqCAP7hnoy0OQrccUJa69Ez/JxOV08eXGYmuI4wwZPkkO3ycPIHlY1ODFjSe+R22sD
	 25eXn/iFhR6MEuvSyS3c3RyUJrskaZCiWoPPdy49gUiDuK//AhJQp3iHeZy3wR9yqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bGOVNol4IVjCr3pYxyTvdTriXJlsKN8lTqsT7s4878A=;
	b=F9J+3P6OLUuMNUGNx4Va8MzzjwN5Eu9XxcywGS7lRYUPeQ8wGCa9L5n0wko3maUntjYo
	 y3U+yP8GeL/B+QC2rtn+K11h/gieHH8VmFq62tEDMOSFpbzAuC85zpQarw4FOXsVqvT07
	 p4Je/oJVWhKySfye+GaUA3b1eU43ZhF6siCSiz/l3+uJX0Vb3kColG0oGV1ojrxkNLs+g
	 wakkWoY6mp+GIQ9D5E4e2KEBs0MbUFk/3qdDCmGQuOJpqXduk5Hi4FtXhuUtslRAdXD3T
	 enza6gXSIBhrYZRL0BQAQsF5DhPX1LSUDep/BmpLh7dr2O2q+93ZYxCXkGk2OTeZF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPQ5dyNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C05606A329;
	Mon, 14 Dec 2026 09:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPQ5dyNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1315E1F00936;
	Mon, 14 Dec 2026 09:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240616;
	bh=bGOVNol4IVjCr3pYxyTvdTriXJlsKN8lTqsT7s4878A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cPQ5dyNjOyvQda49SCSXHqR65l/k8KcettsThf6GYsdwtGjH6zFwuh91W7vMz1psm
	 fzROXoHV2g0FVsuiNkipyLg+dqmQuesZ+6o/De38RK/wC9bKYbXaZeJ6t74KLL4dg0
	 fTnayx1c3Vw3HCP0bnpEebpJhhxvnRc4ZQ/KLHMUnVsyLoHaLt/7JenZPdwFRtYYuE
	 Qxr/eM0jTwpSv/7qesLSVA0nuz5KiiyPLJNBJ63Pes5VTDbgrvxt0vJ/j5pu4eb3gp
	 1BTGJcqQFLqk6xb597nlEIm9iq4ieAJXhhnbAAtx/f4Y9F5A5dClSCjsItjhkfs/Rn
	 n1gPhRAAtF4bw==
Date: Mon, 14 Dec 2026 10:30:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Shane Chien <shane.chien@mediatek.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: sound: mt8192-afe-pcm: Add MT6983
Message-ID: <20261214-slick-hidden-sambar-afdde0@quoll>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:45PM +0530, Venkat Yadlapati wrote:
> +            - description: APLL1 and APLL2 divider for I2S port 9
> +            - description: Top mux for audio subsystem
> +            - description: 26MHz clock for audio subsystem
> +
> +        clock-names:
> +          items:
> +            - const: aud_afe_clk
> +            - const: aud_dac_clk
> +            - const: aud_dac_predis_clk
> +            - const: aud_adc_clk
> +            - const: aud_adda6_adc_clk
> +            - const: aud_apll22m_clk
> +            - const: aud_apll24m_clk
> +            - const: aud_apll1_tuner_clk
> +            - const: aud_apll2_tuner_clk
> +            - const: aud_tdm_clk
> +            - const: aud_tml_clk
> +            - const: aud_nle
> +            - const: aud_dac_hires_clk
> +            - const: aud_adc_hires_clk
> +            - const: aud_adc_hires_tml
> +            - const: aud_adda6_adc_hires_clk
> +            - const: aud_3rd_dac_clk
> +            - const: aud_3rd_dac_predis_clk
> +            - const: aud_3rd_dac_tml
> +            - const: aud_3rd_dac_hires_clk
> +            - const: aud_infra_clk

New clocks are going to the end and then the list is the same as old
one, no?

> +            - const: aud_infra_26m_clk
> +            - const: top_mux_audio
> +            - const: top_mux_audio_int
> +            - const: top_mainpll_d4_d4

Best regards,
Krzysztof

