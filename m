Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264818;
	b=Lytua07/Szszrsu56Yy0grxyX6czOGrpyk9q86c/v9RfC45rQGILew2kxDtcK03nnTWt
	 yDbhmt/pIebtM69wh27PlSZqektNdKSvCGiqm8x1iwGcdG7RFDkNnT0t/n1gsjDn/VG++
	 ryuMOnE9ff/ztNTGtAwP14gmggIk6wJkdkSDMs/pl4Vkj7DCNb0xFIDFOuUQyelKFcXgO
	 vcUA/OYG5dQRem/XTb01ZKwJB7DOjHEUyQM2rEzTZyG9EMHmcYt/WTC0C7h6W+8dotBD0
	 RnZayp3S8112YiEvnPbDrZ3AsJTBpJZvYOe3JTXI7GigwmBBXvUpHPKPt5kpo9v6laA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=mbg+xuzatrboER1BJRmFK4j/bsBpMhW2nkZ+vyAUeivDpqZ/7l9qFeuHYEXskY84w5KJ
	 mE/rxSKwnFVjv0V8LK/okp2wqREsbejB+AVp0E9zKK3h9fCBM/zpwcCCjw00jG5J7Xbvi
	 wXaFNuHK76rMbej5VeXAPBaDkzhQzTBverbGG3QH7urTpeHfpy+vJBlBdxpriHTZvG5gt
	 /D289Ge8t/buY3Uc6kJjxfh0LetmonBxI/EWllv7Bdpo8IBSbCSOTa4674ceZimOXL1fJ
	 5ZwmznUzZ8uJB4HfWY/N26PR/Vo7tdB/mppcOX08RKdJtW0UlQvz9p6jg8vTjPL1TQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F69F606A332
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F69F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2915470b3a.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=c+41j2A2snWdzH+XumdYHTXaUtmnBi3fUpNsNawi6eXpG4nKBuFTphoa+wgmDjZiqX
         bbbUiyHRk4xprBNMHntNQda3VKDrN2ruiwFBPD1zICpqeAWWud0i3kRBCdQrl8C/4W/1
         Vfw0siBBIb7p5IO3GdLoO4kNaPTnNpXXa//p4ZEWiWC5hR3G1ARgU4mw80GoQ3qxPNiV
         jI95rdFmaJ4tp0x8ugbiH8DrIxMxkI/iGUzCyyROi2sPeIpSG9ONWrxX5vVKTD43SFQR
         GzmtKogihttmLXtTfQANm+GeJmeGN0blKfgNHarBWgnGOCaa5BUpAe160++Z+thJWf+M
         uZnA==
X-Forwarded-Encrypted: i=1; AL+hErFa8xzIn9B9hKZLHQH4YHqsHK+mc7pYktv01i9HbKFRIutKyQKgpEL0S53C77NqLwgLAOsN3ym9ny9SSPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wtS/lyFJzCHk3nSiq/Gfu2cKkY/Ynzdo/LwTb0FPwd2vyYdPF
	DB6wRCQMZ3necKnWA4dmQZmWX+jY9/SFXpiNp5zOMx6iKkvLfyNJ/C/hSbrNmtA0Jg==
X-Gm-Gg: AZFdTZeZx+zLADkCg8s430GUvJG7E/WpSx78ue0qcFYSzY5Pd2wv5iFcUEIozNkMvkr
	IP3COZWxUkdvpFfXXD7FXDWVS+rqqFRiwVx7i2xvzQraZJaKSLvtwe7tMZSEHkXt8gJLs4o5rBZ
	dc03oEqstyV3lvxozcV2+azJ8Tx5PRwD486QBN+fRWJdKzuo4oqDVNS71nlZ+V4sp3Ik0twoTM4
	QPiiOhIM51LPnewEAvGyldNC/VZJz9ZIquUhJc/eft5DvbKfNeca4wNywTQSG8NZ0fTokrIiDk8
	s7bkLaxLMLc/uzqpeYqQKgQ1eXu89owVBj4Z2lKkA03onjuyfLzjOr85L8UU4N39EsjYR91/x8i
	c6tF76fgSjr2x/gJ4Ahhw9k8jg8/OVzxKzF38PcXAHxCQmkrmJNcFXrFZ/s9ECh4r4OoCe2W/C5
	V+inE0rrsHP1byhcZT2mKm+eycYGJaShGXndJksCWPbuZIvdaPai0Pxy14cGUnSG00VMY0Z4Xuy
	k4CpyGeyRXniUH9C+WGn/ADwC64ld/gN3qEnts4NBrQWPWuGWL8hMUVYu4trWiongQtwLbg7cm9
	lHHrmuN7AXjjQhBAqZI0q3gIthWfiBWG3NGslo3ogiJhVM+jHhjBo9CCI4SBvwP57IBzig==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
