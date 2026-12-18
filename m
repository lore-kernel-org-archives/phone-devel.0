Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.244.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598984;
	b=KYKhMqLMHtBrFPlubECeFbRWcpDcoLARTr2TK7DvvuKVO/y7oJvdo8j1AFRByWB5z7bY
	 eRgE/vtG9yjz9hlt56TR17JHH2OoYMUnqEqtTRtv3I5UnNFTwh3wGcemkMyDqPoSMXwJ2
	 vUuYEcI2u2YRX5yKrchTSKyGibwEcF75oeMnNTJ4G4KYSmAx4q/eM5A+m+/4UVRoRG2Mn
	 V2C5MKOMn5cLA+yU9DTCo3blxxdnIzW6jmvWgiAvxHqY5jLIHwVto50QKkA/SOwMtVtue
	 NePV2gtZ++AQlVhp9jsvu/wmhwkP8ITlQv9/yyREo4Ybkbm84h4XbW4z0S33SrvVnSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598984;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=et+50DGAV8T4Q6VDVwmdxF6wz1fiNtOk4TS/pOGfLsU=;
	b=f+8Dlz43jWu6YDQpSgbwdAoujmbz0IxSamhMjsYiaSWsklTcF7vgcoMExXDsSSd9nVL5
	 1Ll0AbNgGsAenIiryyiMjqUyfvXwFOlgWHflllssSZcOk0zKl6gqw5uv5RmbKkBse8bHi
	 R+XWWl/xxN6BQgWuzXT4a6mA8Czo5l/YXZyGI+nFAp/6rFbT4hZHjrjdjDO4MCQyTugo2
	 s3pf1FstJnXJ9YEhAVpzsxvkX/6xnE436uO+UPVrb/kzL3XSGIHDQsavQKoHaOnRTyJ0j
	 ia0fEtnVdapuxz4s1/UYYS214ol8GFGqz7R/nm/lw9ORGWXZot1IEJ5SI6DirSeJ+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=AkJU0q1v;
	arc=none smtp.remote-ip=106.10.244.209
Received: from sonic312-19.consmr.mail.sg3.yahoo.com (sonic312-19.consmr.mail.sg3.yahoo.com [106.10.244.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2AD606A6AE
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 13:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2AD606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=AkJU0q1v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598982; bh=et+50DGAV8T4Q6VDVwmdxF6wz1fiNtOk4TS/pOGfLsU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=AkJU0q1vAjOCK+EOZDTvTd1tcaF47GHUMHCzlqXxxdCf/O1vTGwLnDLvbjjuTAJdZ79cHSgGvs/
 VdpGzcYjB+MrI2mUUKmh7oIQ007d7QRtJ6IB4p+fG9WPb70usiaFFkI/XNXObTEFc/FcBXGyPogU8
 3LjbfRQp45J5PtuCO5b7BEM6P5znEqGD9mxQBunKoPx34iO85/r1GNmzBzZBp2OwHDIu2rTm5hcF2
 FzxjZl7VxkFjH3KQE3Y4EfLVPDKFI1Lu5wf8jZzsitoBG0ObCMWCfOqQZzW4WPaFvkVSuReyAc7vA
 MwbvuBmX7yvMRjgFbST4ReQVDRHRBKeYk+TA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797598982; bh=n+DRJp5fQjHEJIU6HamJRWJq0AhX9rCFTvZnLf4J/vr=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=CYrnz8P0twkYOjv+V1OEpecbFuG
 ROKPZNseUzsLGLk3gFE19MsXlOkpXe9nzChGz4EAoVrf4IT4v2DsJLLa6zHdL8ZJy6jYaMGvADoPg
 Ewjeg8wTCN18uKyQc07BXnnKKF445Tj1AwIpMJ26GDstqvqBnnXpXkQhYWh2I9/r0rOBT2V/PqRfe
 eR7KOnQZyCYqpLZzAKiqHLnEAYfVnF4qMpeBTkFlXjsXa7giB5Or66zpExfiK5CRVOlNN/DQDGY9w
 I+3gjRTuqVGMVFSJ6gPrefnM0HkSk+HnO+6iFkbOZ5lF4XqeQcD/zZ121r+mUgbiNk2izvadLvh9R
 9HAPxPA==
X-YMail-OSG: x9vXvGgVM1lAMki0qCfJtPW.aTU6vvGPVCSasZJZ.eFG1F57GmtsqAO7l4kT9Ww
 mqM99jeYQiUbDpM_DvjwSB6xarCp3GRAq6HNGSXVBiM_hZyMiTXMI8N3bNYAkXoQTE9h_SHtUq3h
 i68BCS6s5h62pT6Fp_7M4AmNz0XQFj7DVsMR.lSjl8Vw6tQV2kTp1MtdEWeEKwqwhajK5kZPryE8
 PzPMWuwuzW.AjMk60t3tEXtT0brZuy8bVKXBJ3QCf06AAFeRDU.ymU5d8phAxWLuu4laLrxzqgPV
 ihAV9tDCaZeWJIkcAFiQTjVkqO_IH71h24KxXhF_ACKrsWWsbEF5SQy5O58mKCKG6fm5Svy61moP
 0jkQjfQWSRrSKZ8uYEOSBisLrvBTSxFMXo6qCEy81pXHmcE1rWdziyU6tbD.y1MAkaQrlcCVSMWI
 L3kvIjJ35zpO9__QXhize6W_9L7NI7Dly4bNoip4OIUYOmtrChbKdPoIrFuuLeNDKA77NmqNnxUi
 LK5o1PH15XY_kLTObKB.jCQsMlbThAb_cSKtUkNhMCohMAwD6084yFPvYbuLId8.pLbpLo0mm1cQ
 2k0ejHOUwTEv37jOYR.OivQ8HiWGd9YDv78OqyhCKIaHs_.XKN7lPiF2EHksQC2evLp4kM1ZsMwd
 _5InDafpRvGGw3CxKf5XqmuJS8bETDO7Kt2tz621xLM5v2c0Uw3XUGv7YIwuttzLBPBD8hJK3ME9
 g_GX29QX9PFXVH6qbkOfueE2cb0vHrk_bOJSO_t9YCnOBQFrptKLQlbCQmSHy4KkMPHRAzEUdw9f
 blhi6pHIv5ITXaTLCze5gfqDj7q4S1XhvXW2rTR6ZC976ZOkMzKV.Axpvm5r1ZlPEcqUaePuNEXn
 eztma47lXLTMOtR32yXf_8do.fkrE_pHlWMivqZEtIrtnVjI8fgvqGrYHLnHFMH8R3So8fLURzxZ
 P.f7B0uRc1_HGdqzmNgTWD7cvMXliDcMUGzZpgd9BejcQ280qehzWKY59upOKRte.5IGpKL2h0V3
 shC8KzalFbyakQq41L_r.L7nef_KMD2sWn6DIaG1dlSuBaubot55ltbao9MrCAjPQ4MlIcw_DZNp
 vhcDO9TKegJFrKqbqNlb08g2oaiH7XGS_n7JZOJ81ff1Nwz6xf9_Z3SJGRFa1mKJ.ww6xcCH4U0O
 Sl9U6kv65MVTUZX6EVschFzbStsC70M_DtfedkvL3LdjhzlRIE1Pz36PtXLJzGzfPlmCZTlXvdtg
 Linju0QThVGud0xNxK1DNVbhk2hdDAL1sP3pnSlKI9aKvhwulcI3HjJDro_moL34ouBv8qXR6D7h
 LGvysVprgDRxW8epbWbw_djm0zBQO5ygHhYlzO0KEbqNQHFSYiKr0Pm1OIsjGR6npPHK5MVHiRZx
 HmLQbMytWsLR2JhMV3MO3RLl9uLGs67.drhnYf8jMs1xwIEXTdQRqRqqR1kfBH1BHEOmrk6WDxJ.
 SMSFWOlEq0JIxR4TZs5rAdQXgCeFyo1Cvrx6tPZWYTfjJK6kxmnuKC3aWlIZHCLbU63f7KCBs6Gu
 fOkvWw5SHxX.Oz56Aj3S8MUa0l5b1T7ZpNdhfLOJ_T6OSq6oIiCFhwYQpm1pB3Aa5VblU4gKbXAI
 32ubF8MGloKQ3ThXpg4CZB7bdpEOo3TFhom8RfKgxUkUMmmd1EifVURMsBJ57gjcwp9hW8iDmxb9
 QVTR7IhhL4kUJy3wMyXALb8oyL84oeP.fHNQkQGlsnTYq35BQX2.dUFdzXpk9FYzQnHE6eHBV5tI
 fEz7UN0tj_UQZuj99C0e5SqeH1lcMpzQrTDXU46oe.cB48qDATrotd.Yo4LqEkc7smtxKO4zic2g
 yKwuMGlEwf7wzGMQWLjMI8wQLirQ4TLeTGlZ4k2qM4vW7JjBcHdn3eHK0FWEn4R4RXl5axUOLxvl
 ZiX9kXuHmVbRw8N.bOAksbOeoW2S9RfpvB_kk4YZaK7sKDsLsZpngqsJhe9wWo1zXJBZfkwUSwzu
 etVl73AkUmvndpNfw342TSooOEtvRkO7BcTJWVH.nJz46ORcVHyjdc5IK8rQ.xGBa7MrHpTO29Jy
 Vivfp5pp8UgVPIEkDgoiViLc_4KoQfA4bHRXAUcWOzB_Ed7lmF2IPoYdYE4x3u_3ERMEFW74YGAJ
 L7iPFx8L_w5yr1fW29Vt1RZrWff1zfe7pTnVVGetbTYaD7fFr.Ds8iReGpBVlXuFmd6mA8eAPL0Z
 icTJ3mQC7F_8S2vWyY8DOQuA-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 8b2bbaa1-3168-49c8-a343-30e4365fa683
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.sg3.yahoo.com with HTTP; Fri, 18 Dec 2026 13:03:02 +0000
Received: by hermes--production-sg3-5ff9d6888d-hm969 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0f3d508318d859a3507c7653bb6d2608;
          Fri, 18 Dec 2026 13:02:57 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Bui Duc Phuc <phucduc.bui@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a board doesn't define
Date: Fri, 18 Dec 2026 18:31:26 +0530
Message-ID: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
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

Hi Phuc,

On Fri, Dec 18, 2026 at 06:05:39PM +0700, Bui Duc Phuc wrote:
> One small question: gpio_prepare is also false when a pin state is
> misspelled in the DT, since the lookup failure is only logged with
> dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Good point, it can. A missing state on its own isn't a mistake, though:
boards define only the states they use (the binding example has just
aud_clk_mosi_off/on), so warning about it would be noisy.

For v4 I can catch a typo where it actually is, in pinctrl-names: at
init, dev_warn() for every entry that is neither a known audio state nor
"default". Would that work for you?

Thanks,
Venkat
