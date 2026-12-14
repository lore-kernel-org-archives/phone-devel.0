Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.107.17.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243217;
	b=BLRhJpvcyzuqF+ROs7jKdtxhdcnMqDSeJf4RV1jEJSewh7kb0r/p/GCY4nplJ1NdnM7q
	 9lOf8ENw1HJ3n/pyPlY1oa5M76wCLLmbPDVrI7Aw6o2HVV63/6s/X5VThgBzQZjPG9Vh5
	 C8zxNeoUHQS30eBDuH1p2ophFPg6zRmRMm2ZPjQ/355cA5SReVUpdqpr5jFN7RiWPdv58
	 y1vp/ZvIBXbqe/J4x5B62SfdhxTA/KhV64T9d0LS0bBPtrEieG8NXudgjJ8kCSIkrRjIm
	 jGEFJilASowksoRtsE0njx74oqIWGAEAbhyOLJ4Me5M0ZrZ7Qyjt1KlrDS9on2GDhRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243217;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vYKXepqumfYqMAK1OHPr4dogMTEm7h5tqAKgQlXFBVA=;
	b=tZKR1McYnD16m6cA9nJuKV25erKD7x+s4Bhmrj4tnpHX+VsW/4uEe411gZk1en/Cu54w
	 1WE7/vBCGUmQ7g9vPHyI2NL1xhlun7hWE1ngBAmWmorUgKPKrn9+LcuhKn+wP2Tfb9QGI
	 ErAftXkRHQh0D2zM6jFHYPSK0G0fycDo6Gy9j3BZG7zhNwnzJVhoejJdku6WxHxNO4Ixm
	 RCJ+JhHi21/a4kxo7rb8TzWbze+60T7asWWd6Av8T5dKQQ+Waa83Y3leIoF5eN17MiQb0
	 B3qIW9ns62+87lt5kj4kIA/docBMcazbfLfcXFhUIQd2TjMozfsS4wlgsxYbyHaZotg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=altlinux.org;
	spf=pass smtp.mailfrom=altlinux.org;
	dkim=pass header.d=altlinux.org header.i=@altlinux.org header.a=rsa-sha256 header.s=team-smtp-2026 header.b=qQk6PKBa;
	arc=none smtp.remote-ip=194.107.17.70
Received: from team-smtp.altlinux.org (team-smtp.altlinux.org [194.107.17.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB14B606A336;
	Mon, 14 Dec 2026 10:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB14B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=altlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altlinux.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altlinux.org header.i=@altlinux.org header.a=rsa-sha256 header.s=team-smtp-2026 header.b=qQk6PKBa
Received: from [172.18.0.9] (unknown [213.176.17.252])
	by team-smtp.altlinux.org (Postfix) with ESMTPSA id 61F9960034;
	Mon, 14 Dec 2026 10:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altlinux.org;
	s=team-smtp-2026; t=1797243207;
	bh=vYKXepqumfYqMAK1OHPr4dogMTEm7h5tqAKgQlXFBVA=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:From;
	b=qQk6PKBaA0kJWNxSV49mdzZdTYf1Yc5UpyoIYMIgwV/S/wCRAWHmKH03NF8alXWx6
	 Zb863eMXdZxYo5QfjZCuKPsr8Gz4bZXsJRDWQwgsl1FmM6qGPyj7/BLh9dPIK0wPtC
	 B2qzl/n+Tw6SbzArCJOfvpQkrnC1fRFGBrxnXLiinY4hN2ojoc39sZ3L+Ub3DpLCMh
	 bHJP/GTcjusPwR1h9q/3R+OcdasDsgnnSoxDU8E2KLfaTfyZ0sfk6C2KQTT7q6Z9Ve
	 BT0IE7Za00g5xhTIZ8wDpMC781zq50YtpqUfEgIj7+7H2yX2Hn7WXgyFOz7fpOA3fM
	 rEMkfORO2SGgw==
Message-ID: <a00b9a86-8a47-4e9d-a1a4-74cb414e5c12@altlinux.org>
Date: Mon, 14 Dec 2026 13:13:26 +0300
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
From: Vasiliy Doylov <neko@altlinux.org>
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Frieder Hannenheim <git@fhannenheim.net>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht,
 Vasiliy Doylov <nekocwd@mainlining.org>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
 <ax-mKmMKs_F8lZta@monoceros>
Content-Language: en-US
In-Reply-To: <ax-mKmMKs_F8lZta@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 11:20 AM, Uwe Kleine-König wrote:

> On Sat, Dec 12, 2026 at 11:04:07PM +0300, Vasiliy Doylov wrote:
>> +#include <linux/i2c.h>
>> [...]
>> +#include <linux/mod_devicetable.h>
> Please don't include <linux/mod_devicetable.h>, <linux/i2c.h> already
> gives you the *_device_id you need, so just drop
> <linux/mod_devicetable.h>. (<linux/mod_devicetable.h> pulls in several
> unneeded definitions and so increases the amount of build depdendencies
> for your driver without benefit. As there is no good use of that header,
> I'm working on removing it.)
Thank you. Will remove it in next version
