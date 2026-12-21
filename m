Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854514;
	b=YfSb5Gp+lWtko3vUOZXDAphALx4+SppuilxiVxI6/E62OVTxxQ5u9PYesppLdmYuJoay
	 5nIsv1TcwsVtj2EYMuv2pKlHIsLVmZ7OkF2x6EuRcR+0d8Fto502zU25UGE/1DPYUHKdY
	 FmTXtUEkenQCi/zLpiWiVbE1cOaUY4YkJxJirTc8G82c2naovDzy+wqzAjCzG4iv9fsoz
	 eLmkas9cgjSqQtTgsw13xdZ2gbZsqRpOtGiM9kqw4jRNhZl6774S+7cl3xiyNLzE/3gHg
	 bW+9BDmY2I+aiEe5bw/duqOGw2XJDP2HjlJlxBYMHOUCwEIVqdqX8LcwuhQ9NQxI3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854514;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=OiaI+YrN9IpNSsBCYFWKOEsDUBa8gvKhqz3aLMItoQ4=;
	b=UZF3Gs04KhU2FzDQ4m5sE1ih0Uz5hQHkxOZ9Gr52tYJaEzjxu0FWuBikCeg5hmlqlcvF
	 4LI7c91hj4NT5TuHsgFsTv7Yvv/MjIVYO31n+llYNQzKyVuqcvzFVFHJTfHvaPyJDhLRv
	 v98XyeB23zdpe9srI+MXVA5gxSwqH67hGiqMOqK5rgwtV8VA6iyU9zKi8uKO3VyK0gGhE
	 gGbT/XqEY+7nfd0DGtuNOdhyKZqknlZg2LYuv5YOe+q8CCGvNopwnr0qLpQ0UwESvxudT
	 eYPm+6q4va4CrgFk371uPaf3fkk+OJQNkZOgS1UaOnuo4ZD+6pbFJXpUruqNGBtmM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LRLSpdYv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4176F606A31A;
	Mon, 21 Dec 2026 12:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4176F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LRLSpdYv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854512;
	bh=opSzoCrxf8iP4/NVN5XRIibIzDsY9k29enOVeV5SiGY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LRLSpdYvVl7BN1tNNAEMkhjQucU6ABvQ6EN/gUGuZD+tR8Hgc0eA/9OlqhvK1Ohrr
	 ZloKUgineP3xFZZQtZ3bWa6/5nwRx/jgVQUowyLTz47ZK4wEQNaa2rCctLjpA3eYpy
	 Tf739FdCJxla+JOo/RdGlBoyq050/oFBcJEBDMVRQ+1wxwFYCti7dym+j1C1Jt1YII
	 TjVms5g6Vz/MmWzwy+5/gCWPaXP1DbNoaZTb5jcWDnVmruKynbg/PN3/FWBakOnBwg
	 Dc8ZZyE/5WHDhSccafFTLh6o4BPe/ZJPBVUvqCafIsgnCaAZXAsCvIif1cQHumKxG3
	 ctI8lSKBhRFcA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CDE9D17E034F;
	Mon, 21 Dec 2026 13:01:51 +0100 (CET)
Message-ID: <78485f6b-4af9-4205-8a2c-9a5d29cc6c68@collabora.com>
Date: Mon, 21 Dec 2026 13:01:51 +0100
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
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
To: Roman Vivchar <rva333@protonmail.com>, venkat.yadlapati@yahoo.com
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>,
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
 <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/13/26 10:17, Roman Vivchar wrote:
> On Sunday, December 13th, 2026 at 10:36 AM, Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
> 
>> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>>
>> On the OnePlus Pad (MT6983), VBUS isn't wired to the controller: the
>> MT6375 PMIC senses it, and its Type-C port controller reports the
>> attachment through the USB role switch. Without VBUS, the device MAC
>> never sees a session, and leaving it in device mode while nothing is
>> attached keeps the controller and its PHY powered.
>>
>> With mediatek,force-vbus, force VBUS valid in the device MAC while it
>> works as a device, and start or stop the gadget session on the role
>> switch requests instead: USB_ROLE_NONE now really stops the device
>> controller, after the gadget driver has finished its disconnect, which
>> it may need the controller for. The role switch callback does this
>> synchronously, so TCPM can't use the connector again before the gadget
>> is detached, and the role starts as NONE until TCPM reports an
>> attachment.
> 
> This is the wrong layer to handle this. Nearly every mediatek mobile SoC
> since early mt67xx (and even some mt65xx!) has this exact issue, including
> many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> properly.
> 
> This should be handled at the PHY level instead. Take a look at the T-PHY
> draft [1] and check if XSPHY has similar way to force role.
> 
> [1] https://github.com/mt6768-mainline/linux/commit/3ebfa3c6feb97a45716a095a80b69191f8c9f55c
> 
Roman, you got it mostly right - and I can confirm that the mediatek,force-vbus
property is a hack for making right the multiple wrongs in the downstream kernel.

Fun story: during bringup of some platform, we also had this hack to get USB to
actually work as early as possible (because USB is a nice commodity to have),
but then - of course - we removed it in favor of doing things properly ;-)

Cheers,
Angelo
