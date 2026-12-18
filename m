Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576891;
	b=XGwGUCbFSALl8sK8DY4DuWD9ZglM/tKK/q3uSOGsbHoB4CuwaC0VtFBnQHWOvjtwIwS8
	 /jfHz3/JPQKpnUfZKfaqSO0PoCGl4P+U6LwbejK7TsXhIVDHAcZ5+ng3A6BD1DEOwqqB7
	 T8TYylF2R0n3o/zMxjlCK7Dd1gmnTXG1WvF+1lIdc0M3WruffdoLlPH+prGbtWf4JX6br
	 S5G4H7zArHfAVABGxa7NO6Di0k4zUw1QQwEvVw4oYyI7JngnxwpuaQGKCHN6WThCUuKx3
	 3+0ngzXOERM9xiH7Ryld+Pt0pm8cLQodFD6oMTF0Ju7h0so2AXQ8BJTRX5yTap2UH9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pz/5mNNt1sjabV+5gcsefC/+OTN8JGyDrZwpt498N7w=;
	b=k9cXdfWh8/gIgF3ZStXHX7tHdAInxysgyqelTaP9TXHLoNhultlY1byA5MfGd3P6r/5P
	 ggNkWDXb74iDB5kbZVuFuRNen0tKMFdBBhnuYVIAnUpSPp4xIsXDj70c0ufjF2vaC0XrH
	 mpb6HtLQZ47Qd+TSNACyPRHU7/o3D1DknKY4QiW9SgBOIpfv1vf0FKzxPYgPmJD1VKW/a
	 dR+GesQ5Z4t1/lKHJW/Jg0hlWlYCJdZaLDkwkUrDSoML6DqFtu81FyhN/wZKCCxP+yu9f
	 jlC+sDx9F6jAGMbajreQ9knXxN4PnZFOM5EGu6Q3c6PlS38sxPVpAb48oJ9LgWH6Zpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBQvClCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6CB606A32E;
	Fri, 18 Dec 2026 06:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBQvClCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD8A1F000DA;
	Fri, 18 Dec 2026 06:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576890;
	bh=Pz/5mNNt1sjabV+5gcsefC/+OTN8JGyDrZwpt498N7w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DBQvClCRhWsP54jKW4rfWRhms5W+9wy0ULHweCmpxyKjuO310UduTF8mixY1e8Sq2
	 PjDy79jhxRnwP8b8dBsvAVienTZiqSCY8B6bAKSRVmdXWtQ4CUVMlroTl2Mo5YYmJn
	 L8bBJmlzQtHXjoQipRBdfUcMMbKzRyDTZo2vC9uv9YJJpUNZt3tUVDLzNOtRj7neHP
	 OjCq77FUEoIHSZXpW2q6KZs3gXyVbSLqovaB772ncPA0GCHwIXAhbXyFnxCuuxMh4u
	 2MAgs6Jnv71ksYqQJ8lEw81sSi3zv7yHaKz3QmrxvgZn4w4e6kkhRtGfDW+m2ClYNg
	 M+LYnG4p9bULA==
Date: Fri, 18 Dec 2026 07:54:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	Shane Chien <shane.chien@mediatek.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Chen-Yu Tsai <wenst@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Stephan Gerhold <stephan@gerhold.net>, linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	bui duc phuc <phucduc.bui@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-mediatek@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Takashi Iwai <tiwai@suse.com>, phone-devel@vger.kernel.org, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>
Subject: Re: [PATCH v3 05/16] ASoC: dt-bindings: Add MediaTek MT6983 AFE
Message-ID: <20261218-terrific-effective-reindeer-e076ad@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-5-d756b6ec56c3@yahoo.com>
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
In-Reply-To: <20261217-aries-audio-v3-5-d756b6ec56c3@yahoo.com>


On Thu, 17 Dec 2026 02:30:14 +0530, Venkat Yadlapati wrote:
> The AFE of the MT6983 (Dimensity 9000) is close to the MT8192 one, but
> it has no audiosys reset, its bus DCM isn't controlled in infracfg, it
> has no infracfg audio clocks, and it has an audio SRAM for its capture
> buffers.
> 
> Its clock list is the MT8192 one without the two infracfg clocks in the
> middle of it (aud_infra_clk and aud_infra_26m_clk), so describe it in
> its own schema rather than as a variant of the MT8192 one. The clock
> names are kept from MT8192, as the AFE driver is shared with it. The
> audio SRAM is referenced with the generic sram property.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/sound/mediatek,mt6983-audio.yaml      | 288 +++++++++++++++++++++
>  1 file changed, 288 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




