Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907138;
	b=GrrX0ZYbZVfRQdt33Tp0w7J4r3yFv/xdtPG+z9ByBiC4L21tHTqLCc+6UQ4incZGjsZH
	 W1WYlDaS2QD7ODCYubIMCX+ebp6IchR0vQrl/YeYs7nvbUB8ffS74sWoMqnotyLCVdWp7
	 JhwJtTks8VwpajdoI9k8k4qZ+A44F+XE3O+M0BmDeM5aG69e7lfxT2q2dceTE4UCS7KGh
	 Gs/TJd8DzitTQ2HDRS4/k6SSC5OmPfOST3z6iUopGw6sJEzVqbV660/88FL/eHRraAksn
	 iRo7UaZnzHulNr+GwNntKLpkV0dc2q4nTjTysUf7Ntz1OH+wvuNm4DAKZIbTUbqIMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
	b=syGm/oBKZeWDyJqm4CXeSCn5F4kXZZYw8n/lOdF9cx1DUhqDm7KXTzog080U/I4DQEvd
	 8M12r7oMlaP7X/jKWhQlmifAu68kb7uUFSpYsF/R7BDE5eStt/Gp5APOUSjVfSR770Zca
	 I4Rw+8BZRFQdbPD4HSuBdmmoflR/79zWmZJW7Sv2GLLghwS42JO/0XG+W/3r7ldp+BKow
	 OCtfewNM3FAXZsfFr/PrKS2nE1Qp0W0rjOWUtdjiXN6baPBY+esRvA7HMZq77LX0/ibuM
	 0gN9JCpCQTRJ1t+VGdXRw2Z/3qA/a320qFlJEa/PyuiixeAef18r5E+VKWY+kPkeOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lO6q9/xo";
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835C9606A336
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 02:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835C9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6q9/xo
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5608ce4f308so3938461cf.3
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 18:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907137; x=1798511937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=lO6q9/xo0Vqrw/xaUDHOZ9cMtZdYkUNWY5o4GR+1QkIIcxMeRfTve1RNX/lQnlFzd9
         wHF7qfdiVPAWlwWzsr3OVG4dZbcGp8qo46PcRSFCK0CAP2MjFy0R5UUGkF8IJXjS7CVe
         M83Z53UydJ2mkhpz2s6clQbj0sBeF3h81TdjebZySqzehygbQt7kyppKcX8xF5gyD+bR
         gIeHgKKyzHUE189ypXTaQhRQCnL7HBbbexH/QybEhd1SgkJ5wMskjVuSfmKHZzT4vBpf
         OZlThctgUfJWtDI9nyqeOhzri2r2qfZQiJQF8GD9KdgWLexokIiHphzg8va0TiOJB0I8
         bzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907137; x=1798511937;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=Urvi4aTbx698BDZjf/UQhY/eFIsBS1MYCWrL4GuViC6JFr5JCbW+IxK1yfDWqEgOxf
         DeA9BfXQj1p59ktRYeYq9ljEZwkccplaF0xkSLOHWeWs5BIqySSimfHhk6tNIxocRQFF
         wHcCp8NE91RUbxCI9yG9bYo/wr1wKMj22FjiwrkY5/bFzmjHiYDEqbvVJwK/FPuAjp79
         Y4aZQgdGl94cyz43IWpuqlyj6/hvTVoOAN48IA2O/P4YRfTnhgBqqsU0CTknFtL1MTgg
         bFzNHJoI6AQ33VnN/XXS8tFJjut5t+25UdZCTmtNW0g1/umcbm3OnNvijLOf26sZvnlC
         yohA==
X-Forwarded-Encrypted: i=1; AL+hErHyZ8QDdm07J8rk+8F9dlJXQHtNcYRJIHPuwNqjQioAzAzp90ACH8DDzwIGpGHffiPRfM6lVKkccoBk2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFq5O5YQ4yWwf7o3tBTUohE7ZpKIkYA1gBhKc4OO0uxsqNtQL5m
	WCeVexhffbwoOKqScIezGraYQyJFBd1FOy51xPebs3hCllYrk0E6/cjX
X-Gm-Gg: AZFdTZc66XOUfPgZ9j+cfcQPg+AlcZTD1eqJfbq96XjjKx332zKG2Xy59VMcYdp8siB
	VW9SBRLmabD8DfByUnrmcGxx91imI6pZW8V0RzFAEn1VXqyF7pjtmvK6aqEpOVfTxerHV1R1zu9
	/l+OWFm9TapkENR0IRd03V3myqcLL4+57dw/zuZ6bZzPFaNEFtHRVv2RbI8zI/pc84EhWupgOYs
	gGGiiyLYUs5Dgjy4IpksgIvDXc/khj5SDqo0jKPcLsRzs8drYTmVZYWhTYzkXMDZScpl+Ptqxvc
	8SnUu9iysQ1JEKz+Tvazs5zF9HWbESjcNa5vRoY9XEHaXO+v6QP2dqT/EaO0mabgnKxqkBDbdAL
	KciWrKNK9gPBggz5WhECVKxiprEqpLnbuNABJKxCTUf3LNPT2PFWX52QDB/T8On4cbmMxGqTT53
	DO+kUeZ7nc3uHJoxKsUOXhBvRb6gRrjb90e0QtphfqEwLjAOT0+TMLxVhfT2wfC2J51rJ1fz+oZ
	G22rDON/qCHTrdOLtXoc6GOGj3MsiIAP2+nfG6WmQlU2FSgzE+csOeU53tFNYaMkSr9HzLdF0lH
	KHc+aN1ueLKFEuq99WqvpYwFG9wQNY8mBduABYYNbU87rDDd5K4i75/EtNI0t1GSTWiHnJNq0WB
	mWsJpfkICnYR+wL5WnTvJ+BoiS64m3BnO2nLLD4DshhpTyV9XJ4kTkuw/yxJtjuoA5tuHoVo3fA
	==
X-Received: by 2002:a05:622b:289:20b0:560:7e30:7eb8 with SMTP id d75a77b69052e-5608f4b4707mr12240141cf.77.1797907137169;
        Mon, 21 Dec 2026 18:38:57 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm57240806d6.28.2026.12.21.18.38.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:38:56 -0800 (PST)
Message-ID: <23b857b1-a77f-4cb4-b76e-cd736de01231@gmail.com>
Date: Mon, 21 Dec 2026 21:38:55 -0500
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:17 AM, Gergo Koteles wrote:
> Add support for the I2C-connected Awinic AW86224 LRA haptic driver.

[...]
> +/*
> + * Sine wave representing the magnitude of the drive to be used.
> + * Data is encoded in two's complement.
> + *   round(84 * sin(x / 16.25))
> + */
> +static const u8 aw86224_waveform[] = {
> +	0x00, 0x05, 0x0a, 0x0f, 0x14, 0x1a, 0x1f, 0x23, 0x28, 0x2d, 0x31, 0x35,
> +	0x39, 0x3d, 0x41, 0x44, 0x47, 0x4a, 0x4c, 0x4f, 0x51, 0x52, 0x53, 0x54,
> +	0x55, 0x55, 0x55, 0x55, 0x55, 0x54, 0x52, 0x51, 0x4f, 0x4d, 0x4a, 0x47,
> +	0x44, 0x41, 0x3d, 0x3a, 0x36, 0x31, 0x2d, 0x28, 0x24, 0x1f, 0x1a, 0x15,
> +	0x10, 0x0a, 0x05, 0x00, 0xfc, 0xf6, 0xf1, 0xec, 0xe7, 0xe2, 0xdd, 0xd8,
> +	0xd4, 0xcf, 0xcb, 0xc7, 0xc3, 0xbf, 0xbc, 0xb9, 0xb6, 0xb4, 0xb1, 0xb0,
> +	0xae, 0xad, 0xac, 0xab, 0xab, 0xab, 0xab, 0xab, 0xac, 0xae, 0xaf, 0xb1,
> +	0xb3, 0xb6, 0xb8, 0xbc, 0xbf, 0xc2, 0xc6, 0xca, 0xce, 0xd3, 0xd7, 0xdc,
> +	0xe1, 0xe6, 0xeb, 0xf0, 0xf5, 0xfb
> +};
> +[...]

The best drive frequency seems device dependent, e.g. on the Moto G 
Power 2026 a 205 Hz (117-sample period) works best with the same 
aw86224.

The built in 235 Hz wave is quite weak for my device. Could this be
a devicetree property or some other configurable way?

Thanks,
Haipeng
