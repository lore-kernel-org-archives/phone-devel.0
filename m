Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325280;
	b=0W3IW1Q8aKn4Tkf6NJaNh1iZF9BnPHFKiLmhDKFFvZPgIY0XwMWQb/zuLmxMmPQtPeEp
	 xsdLzuaoGnvkHVxDkW+hX1HV3Qh+W0PWOvDrYqs3wR4Yj4z/KWzulMODl/QIwKNSTamrh
	 rX0h8thx+VxlSi8lc5dvtVEj2YyUUm3q5DfC5bbvk1h2Hgr4faGdVc74eEAtv7OISlMMA
	 wmTC+4iqex5t7hcJF5bXTneltOTYPrCI/xvlLuR3RNWY+Wr2giK0xd/Wvl5cB0n+nwZHE
	 urdfYIpVorDC/juhJo81kcYwB1nF2K7bZMu8+VQr/XKIOe9PqHhj9h/wL0bcjg0ja0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lnd7QN9Zj3RDSO6mbT+egxzU8QOdkAeG65Ic2mFO40Q=;
	b=mvdMUrh6WDLyynNpt9p+Ki0mUgOdmRelsjSSmXae3ljzTM1HPdCTB9xY+LdIGU+2GWIB
	 RokPGPNaCe2fiZ454ik3EfxX1SwvgGFEnDFk3qF5owZinmu/kcAWwQWU4xv/ps2kQCA2j
	 Hu3IyamMG4WIyI9StHwaUuAw/Z4zJXmtsx0kPd/LqF2HOpBFZjRKtBmWmVDWRaTRZrk08
	 ZcNyfQ5YoMZw0kS5pvCQDudmngM55FGrPx2TTKCSNeEqresDI92llsSk90focikvR0Db1
	 NTCU9wFia2cfhhctyfcgQaqUx1IOwb4daqJMVZDVd34ZR7l2GYLIcAcbnOeXSel/Iww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=2ttw2bYk;
	arc=none smtp.remote-ip=91.218.175.61
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742B6606A332
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 19:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742B6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=2ttw2bYk
X-Envelope-To: phone-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Tzj2xtrnv28lfalKR5Hx4OCow1sObGbZO4/IXDJxyic=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796325277; v=1; x=1796930077;
 b=2ttw2bYkiXoab2+Geuv9CZ/GVfdMRQODasrr5mtQpQqLqBT5WZ4RzCU7al7wvOrJWfW7OhVa
 T9tFOZPAFju5ZMilJJy9uqBZbUjrPUstAQhCp8yeMPGI5wBVeFIZHxdTG0XY4+Wn5/jItAaInhS
 4SdgYiJ/IYkuZD/pMvx8hVirMMdFKMCvNLSdo7+RAG4uT+lkkzM821EBbLs3Wr08a2bu7BePjYF
 dzA8ljzkuF1EkavgMWlD07lh8ZQlGTBvg7ZvwI2w1wENzMpixFLVShXG5uACx857I6aa+CWS7Qu
 Gz8HI0Fasbmhhv8YPx4iDTQ3PzcWkWlkWM4WEHhBssskA==
X-Envelope-To: phone-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 94b73e415c8ae733;
	Thu, 03 Dec 2026 19:14:36 +0000
X-Mizu-Trace-ID: 94b73e415c8ae733
X-Migadu-Flow: FLOW_OUT
Message-ID: <5be5999b-5410-4713-a16e-d507a43d0297@nura.eco>
Date: Thu, 3 Dec 2026 12:14:33 -0700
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
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
To: Lee Jones <lee@kernel.org>, sajattack@postmarketos.org
Cc: Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nikita Travkin <nikitos.tr@gmail.com>,
 Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Nikita Travkin <nikita@trvn.ru>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
 <179622740097.84330.8400831410006108725@kernel.org>
Content-Language: en-US
From: Paul Sajna <sajattack@nura.eco>
In-Reply-To: <179622740097.84330.8400831410006108725@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/2/26 9:50 AM, Lee Jones wrote:
> Why is this being written unconditionally when 'chip->enabled' is false?
> Since aw2013_probe() just reset the chip and leaves it disabled, won't
> the first aw2013_chip_enable() call (for instance when a default trigger
> activates during devm_led_classdev_register_ext()) reset the chip again
> and overwrite this register via aw2013_chip_init() anyway?

I'll put the if-statement back in the next rev, and make sure all is good. Thanks.
-- 
Hal: They're going for the kernel!
Margo: Colonel Who?

