Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219045;
	b=1q52ydUsORKJTp0t8w6u7sC17Lg1hm4WZuDlPxEXu0ZNINcaE9qAmZjowhu84OE6p2FO
	 l056zZBzHqmMeE70h/FxU8B/4wiQKPfVWJbomFWyfQBr55FJd940J6RAdgYdXwhhio4qG
	 g1ZmnDdgnu+p4v60Iw6Gog7KjR/rfpfctxhwFreKFY0Tt10eEkmqZYPDK2jRvhCp2fFOw
	 kxrqskqxKZCXMCmOEcwO3b4nRzM/KfdmA1WNqCF+FbJkJoT1NJMxoTsbAN/fWqT0bNCfm
	 93hFY/EGZQWcgVFq6pT6NDJaaVswTpNZJUlHt5iD/Pq0E/1wHESv1BLXun8jJWL4coA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
	b=RFlQ5G580yWyTYDcGifb6E9lK+TvVhNp+9kRpUnPFku2MbtiBxruMNrFEifEh8rd9Dxy
	 06fMMhu2EdNeAkZBhTWoKWS2sv9wrRFGWWCv0ILFgoaPabUxrwjtCdS4WhScHNjWVqrbS
	 sF3A8Od6yNenW1r220M3YGh4SpCubzmH1Mz1/av6gW126w7fZyLE5IcuiFvOEE1xWL/Xy
	 9VUrdjX7Uici9fqp1jGZJDhptZqYvI6icW+ThP2oWqiJW+5W0S2JXtCvkREevdCY9a0Ao
	 HZrfgBxYxb+9UDjImoYJqfSx2+hCdOKBHz/VwTZTwcceIiLhUj9Kdez8n9wqPDNeFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E60vUUc5;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F5B606A327
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F5B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E60vUUc5
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2295279c88.0
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219044; x=1797823844; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
        b=E60vUUc5vizFmmvYAMjVHZ8WvpdhLzuHqyoTqz0UVNcew+MMYFMvCKnFaiZTxE8w7Z
         KcAxFifm39sqBJdMvm9RINZZOFVQ9o4/XeRSHa4IYGJ8gCFdOgC6HdaQj9Y2OGvEatys
         N9bePTYZz8CMXIEM+EIiu9p+IGC48W7BnJ70kkW7EX0vZsDuERK9b4YmeqLQQyV/gI5I
         TldslyM6rwfHlELdZkZkljU5MEpZFLp8c7+kgU8Tk5YImIt/wClbtykU7Ct/bJ0XcNF7
         CAjCQctYufODLBDlAPzy98pXJZ3w+cq5CS/+YX155V+ALJKdp1mVtyzxssm+jwv2fGLj
         IvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219044; x=1797823844;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
        b=ZMZDkUn1qTcOJOtssMyqwfclIoUNBcnxF1zZCKsu/Bzj9biTjQyIOK8UKb9Z0lGfrF
         uvvjYYpyKR6HkgnCyxz8eDVGhJO/KydoceFbptsXfNciiLU4guKSUe8vhG/ZybJTw4vn
         PnhX04HrT3R60vTg2P7YqtTMHIIzGk35++mjKYUJdGEFreQSOVhLFQmyHeUxzUH05bbu
         zvL8r/sP59CLbEUYmMznkQNdV+h5waPKhVacmHGhcZHc6y/gld3XqrIgQLOVojkvVM2R
         RXqSXlyE89CQ3YimTvfaU/KHO7o3CpNLTvpxnY6+i+IZDsz65ZF5tU3p9cGj2mQE48A5
         QSyA==
X-Forwarded-Encrypted: i=1; AL+hErEf4uLw4MrIb4nN7j9h6ji53OiW3Ry0Msxcq2DD2lXY2h72sUOsv1zh/0zXIPYlniMwPgRCvxi0mYuQpg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fx7GzZDHtBJc/UT8dOIOBHpvETxPsCj5+8EKwuKH6s45jGdh9
	96FgLiQl9oMfXUOZPB61jtY9B6YxPJFH6neSJr7U3qwEF1zOmgwDKsoy
X-Gm-Gg: AZFdTZdwFJWqGpISTnK1uB8YpoOq+uMKUpMO6f9VrsVejMBtXj2olAadQm0kK9UJSBN
	1+nVOFRvk8mzNf4V4KHp2VIbHgNqDuyCOqp6v91XoUvbIHJOyI56aPFKSpwNyZBchw1XeGbTnRs
	hkUm1VErbH/eoC3ghoracSavoj/JFUg0M9NBkfDTkVlvZjPgDBb9AnX0aJtcxjllbpvrCbGtzW/
	2B4AIVk5v2GFo7+cjiXZQi1X9d8IJimDaoSS6zHUEooijsW7vcxgdWgQjfDPfgAWRyCFO0Xg5/2
	YI4h7FDr5fmn6Ls8Po076Ld5GFD+QRnA7jrPIfljGSfyDpdyaV9BebCQkWAIgvChmLCDtNbS5Cc
	49rR6e+LURzUKQLw6nlgMy87bj0QeAzgZd2IC1HLBJRIZEm3x5LBTLJBn0hjCh+tZ4e5NjuCwj4
	fmJfhKmvrAtQ00XANyBPkJpvMaD+V6veN5q3hInmM4gu9JaRTfoAw3VYfIayZYtqAh1dijqYdIo
	kZx3Rl/nPqRCV+hwRwQfTKeZI36eK7ghs3siqTOAnVeDkxhiz5ed1UBdme6Zc4uCdJ/ybl5Y9lr
	FVLiERhxN2r8JN/57/gAsfRe7rMWtYk3tOM1H0QgxQKGGJpT4z0msnrH7tLXY4hrePZ+Itk7KNi
	HDP0WLBEwW0qB1g==
X-Received: by 2002:a05:701a:6983:10b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1b75df6a91amr1802018c88.13.1797219044354;
        Sun, 13 Dec 2026 19:30:44 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm11315957c88.11.2026.12.13.19.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:43 -0800 (PST)
Date: Sun, 13 Dec 2026 19:30:42 -0800
Message-ID: <33d63567ffec9a60d59e5a9585f43267@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Henri Ommer <henri@ommer.net>
Cc: job@noorman.info,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] input: himax_hx83112b: Make reset optional
In-Reply-To: <20261201195456.12571-2-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net> <20261201195456.12571-2-henri@ommer.net>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Henri,

On Tue, Dec 01, 2026 at 08:54:54PM +0100, Henri Ommer wrote:
> Some versions of Himax touchscreen chips do not have a reset GPIO. In the downstream driver these chips are only reset for firmware flashes.
> Since firmware flashes aren't implemented in this driver, resets can be skipped.

Please wrap commit descriptions at 72 columns (here and in patch 2).

>
> Signed-off-by: Henri Ommer <henri@ommer.net>
> ---
>  drivers/input/touchscreen/himax_hx83112b.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
> index 345ece27fe74..d9d57ebf5123 100644
> --- a/drivers/input/touchscreen/himax_hx83112b.c
> +++ b/drivers/input/touchscreen/himax_hx83112b.c
> @@ -132,6 +132,13 @@ static int himax_bus_read(struct himax_ts_data *ts, u32 address, void *dst,
>  
>  static void himax_reset(struct himax_ts_data *ts)
>  {
> +	/* 
> +	 * TODO: Replace with software reset when firmware updates are
> +	 * 		 implemented.
> +	 */

Let's drop this TODO comment, it is not needed.

Thanks.

-- 
Dmitry
