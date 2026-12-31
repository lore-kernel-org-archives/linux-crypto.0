Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696342;
	b=UAJ7fC1V6mgxRGIHBFc2/J5K9GTsBoXjY6qZJnWGxbgUxkccBZO4uU1NOiVoG2hAuB33
	 1iJN6hxocT1b/hfSUqwaE2jH0AH5G5fv/GWxz8fpjMAcIWHmROc1c5ho+72MT1gvbQ9aN
	 U6w4VB2SBABfLJQiTzgt5HMYuniaz5SDFnRqv7mFohFItUj+55EOrchxgJsydlx14Hq2X
	 2CrjvRQ/I6p2gJVYktLcHGyxfdzuWDvZ8ricaYBFzw4OHNvTDA8jY07ezSwGvNuKZeijV
	 GbOk/q1iB0sBhjExAxiaUYIUhJ059a3T9qkom7yDWP4ncosvtZZkBWs+zZjJIEeWW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
	b=h6aWxxHo59JEi+IyWbncMPdF68LcEv1zQAoimN+f3OXP4e5q3yUJiUdutHKiv5qGhimJ
	 JzLyeRvHKr6GL0gUfm5NLwzTv1hh4nmQ6GYTk8G6DQ+gPT/EikByVOra3673EUozcVsiu
	 zs+IkfhYg5sGZm3jJ0CmuUtBgs0U4XcUcAuLkDp/NuPX/0Rb0uBbp7bEK/hOX4qmlR3dl
	 Op6UuPD/nDKJYZexuwpj1JIib7Lpan1LNRjJGTXvVOviEPPvsjSrIfn/pFM4emBFFYoAu
	 CJyXOMGaKtXJMhVku/oR+ycasWPhdJFb7k2y3SiFVgbSfKIJNOSP3YQC0C+rJkpOVzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wP4FXyeG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F810606A683
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F810606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wP4FXyeG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so12929134eec.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696342; x=1799301142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
        b=wP4FXyeGrSPTqgdM74bZWGIfh7frxevFy8oA+6kv53EKQ7SB9aysu0Mj5PwiY0bSRN
         1pZyBW/pXc+O2nNkHEmSajgldQBNE/GvXVbXsAZaonmI028IuWUyg7xOPUopeHcTgEuK
         GxfHlvMq5OB6UK/AVaBgzZkDrRPW5G1e8Zwm5VkXJFVbFobII4lhA/4mgB75YC/08clD
         8kAFhrFRVPDR/nuL/3s9d+h0eG10ILW5aTd8tt+yh3dMBj2KHEa10A88rt0FuhyXRfL3
         lAr49gnICaVilDIvziFLPo86oSwjBOR70bf8AoSbGL3npU4XZSYK0LNTDvPcjcY2hZWk
         6JmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696342; x=1799301142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
        b=F7yTJIbWsBeHgjj2kZtj0ollRa939RigAr7kRtC8lz8IjTmXkoDEd4P+s9cFt87pSI
         PnTKf4V3o9dfZV3rm9GdftDdLXIap6fvdrBQCdedlcPsZyTWXHuJOAMmZVEd/1WBcFLB
         +pWoq6mZtA2KGMC42ViCQVHqozP/hEFpR9a1XJ+2t/1c9bi2yjXLrs40bXq/QlGH+WUB
         /BhU/qpa1Pl7gVqSR+hhxlYw2kXJNWMpK6EUMuXzkcMAheWXU4oMgJAlMCiGgN/2CfBq
         v+Zx5qEIE7CJ/q4eGuz/YhHHWoaYn1fUa+6BoTrzZsP9z+tcfuDEKtgphmx94/mJ6zts
         H7Ow==
X-Forwarded-Encrypted: i=1; AL+hErGW/vJspNNx51D1Da2+S697ImH927C2671+wNVweUAHl3CruSDnz0a7s34Hf5ySsR4mDJMMkxufL3CBZn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtug9eicX3+yyEJVgiWXxmf5jCeKPxkOyi43LJ7JOcAQCYir60
	tHzSlAKLaf3CIEtd6ZUBXIIFdxi6IyFkot7MAzjK+E50ixbXZ9RcsCb0
X-Gm-Gg: AZFdTZftaGFfmnShdOQI1ImFelqJQetTfZ0VygTrCh+vx9akD9fmvZTkk4pNaRluZXU
	/dXlF7PXLndLS0Ax4DY7djBXYeKYroZY615Z5bh/sM3Nc7tqqxJWCA/tNM2pAZkURx9xN7IqaxD
	TCTD8OWqpQ0786XQlgTXwGsAkf5D9bpk9p4raOmOrvZySlhxVPzGAKzyZSNdfhkVxvXIDIX4pYK
	7AxdMRYKRtZQO4z8xdLtjIYmY8MQGdia/FCVtdcnWJD6dBAzdAl9jELOIZXfHN/ij7JRPOyq/HT
	SzseKXez+X2hgQDixYckb7Y2Hh2gEnBErWFX6vRnx6tSa+JIACYOoeye0YtiYipDtO1sobnYu8z
	Cqv/qYNWci3WpMnl0VvVQcYwK6jfJYRSgM81U2zyis0pXEUguSDnMl9Y7RZP5A6yRQMR5W+eAwr
	hNyGgNiLJaqQXbSRsPi0kglrlkwpRijtlTBaClI8TbU7PRQepYtnMqwd4MtMfQVbVAlrRVojmhp
	6abdCpAb9AiWNc2Jln3nCEDrOYt+qX5uLhrLgZRzGVQV+0Kpr45RZaoXWbpB7Q8mSoV28icKjRc
	lHrzCF1cA5OXq4wh2y5gaK6AV0pdZAFfSjU=
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr27043589eec.29.1798696341563;
        Wed, 30 Dec 2026 21:52:21 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm78013215eec.11.2026.12.30.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks
Date: Thu, 31 Dec 2026 13:52:15 +0800
Message-ID: <20261231055215.2176970-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293163@kernel.org>
References: <20261230175202.1827173-1-0xbeac@gmail.com> <sashiko-outbox-293163@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review. The finding is valid:

> - [Low] crypto: s5p-sss: redundant devm IRQ wrapper with manual
>   devm_free_irq()

Agreed. Every exit path after requesting pdata->irq_fc now frees it
manually (both err_algs, which err_hash falls through to, and
s5p_aes_remove()), so devm_request_threaded_irq() adds unnecessary
devres overhead.

In v2, I will switch to plain request_threaded_irq() and free_irq().

Thanks,
Yuansheng
