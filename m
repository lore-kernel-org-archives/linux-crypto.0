Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638314;
	b=cOvq4x7iMA6tE1Y/o+rnFDSj4a0E6dDq5KOto59HH10AEnei7R1yOXQ0qWUYOjyCBkhT
	 gMGwRfObKkdnFSZzpkCyzMIuqjgHU9LSiwMLG0Ezrc9khi0guqu0OkWD5k9t2NR8xMG3t
	 IP6cZL8mZo3F7IQEFtAs4vju1uvYhZIkpBUf/dvTZGP5HUDd/f8YGQk1lNTeH/WldTTRw
	 HgK6mE+KCCyOX3e1RQEiMzbuJ3eeP4ye5YMTjVmXkG/HlV+ef6HD+mat/R8eKJkLX9BDZ
	 kwCIAnpuZeqm28sBmwJAe+jH009wZt5xFfQEGZFymTY9UcekBrl307OM4m9ErulUo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TdbJU5zufJQ2w20+GgYPMuXylV6EwdLSSkCL1W0QCxA=;
	b=Quu+/We3h6gweal6fy+8RpmWpQXz/aE3PA2rW/kpYM2r2F5W92lhzWZYD3mgEDtjtmXk
	 UUJSXpisSjmKjDQoiHICi9rm3+MnGxXmAgMSpC1gE/DNvLXT2VQCXscp6WQajo8CjyuOu
	 vXAwj9lMBvpNE4yVbGmXChWfGxtdfupbPszoY24ulPBiMnk8rdPXZ9I7boTRG4I6a2RDs
	 /lGKv9PSWHlOxQSN+rP1uWlyLcfd6x9EGtancXQkA/XoUurbGfKJbdkEKUaU8dy812RKZ
	 QwMHg+5Sljh30GaNttm3ijQrioePmptlcVn83wUufGl8L12NXHJWkfEOToX8AVfIN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EH9JXIe/";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97C6606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 13:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH9JXIe/
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso12067658eec.0
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 05:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798638313; x=1799243113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TdbJU5zufJQ2w20+GgYPMuXylV6EwdLSSkCL1W0QCxA=;
        b=EH9JXIe/lUKIA/LlcSAo7/F6ITJPFp7iOh9/8xdMvUkT0KWaaEEqN8LGw/7jOtd4ii
         ARptNYXTusQ5RmTIwX6BO1rE+VlMvq9zt3mbS6AitiqGmc5KBZqYQLmcECxTWJjyFeao
         AOZz01mlfSugAqqBjF4Rr9ZKAB9OcmqLbLfZRqlp6c8PEUX2WoRUSDGnft58Nwyk4wR+
         mirD22b5e5kwH4Gw7X2jyAMXHsLC/dmIzIPLQW66N7APuORJBzl8Ry+kNcO2fnW1aeHe
         7j8mUf12g9qdQqImFp/bmzu4andybb7lqhKo3O6o5HvULz5jKjbRmx+7NHkjRzSlnUbV
         vjDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798638313; x=1799243113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TdbJU5zufJQ2w20+GgYPMuXylV6EwdLSSkCL1W0QCxA=;
        b=Hh8Qa+Zgv4ydOyaBjlCg5kqLCs4YiKSuXkiCO0MF4gbo8uZtAPQpnQAfC2YGchuKfy
         E7rRmwhgj9YT40bv3FsDCznR0BU2yE3YC3mzJZTmj4ql1vIlRkJCvEJdNgwqX0KkoAcj
         PAs4JfNNfu/bOBWDTGke+YWMtCSlGFeEVCqZ39YpeFmg4B/Bj2yIp38hVrvRIvRKyXt/
         YLL4Gzo+nb6MwnhKxOnFAurTc1sPwk85S5BrjvEPttiLIs3OhJz8euNrdFPaUagcDRZm
         3Rjq2qmP6wJnl0UBcm3WM9iTPexLEbZwVKbCdVcfTUrCKCI7w7lvHSiFO7AWncNgktiJ
         oCyw==
X-Forwarded-Encrypted: i=1; AL+hErF1n3GRyxVXgdNw3TjCtOFaYUdJttSXZTAXBx1chbrxpWIZfcrOVUkk2/4DfMQNjzDi9BgoKSBvLS0myRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcW5vaAbnG1sRakL+uEkRhCLtG4k4r4PGW1GjZtDwPXpAJpDQD
	R7hadgVJ/fwSAjRZvc0BCiX8I9JIwuMaIN05C2u3mS3OsCNhQzMlz/hE
X-Gm-Gg: AZFdTZfbuOeZqxWRbta1jgJNHbaaJL3civwFYP8tek63K/iaqY5dVkLrviEmjSheeMK
	0tb8j63+wrAw4oSxux/hLHqNTmLLb0vdKfEHKmbxzJuZRqEiT+pmpF7HJUbj+HSpSuJYYYtyro6
	gI0RwG5JIiFuWh8wfI6sIIc508/orc0TAiJD71I1OjkYPkefNZnYcXe+c9jzRdWdAa1fmRcpuMr
	SLAUqggFH5IyJzQ+GsOozUp64t3c7s6wUsljAzEuJ6nGEcZAAaG16e56gPm5Ak0cRq9y7CcxEOC
	6iWBkdMN7iT/GaRG/I0iIK64C85CJ9bstESHB2ZXkmxwpQf0AR8UsiTRAuHFNEBHsSGpVeg5lAX
	lG/4NL3vpLKhJsDX1EXff+WHGp71k2Beeg8vzIQeUZsg2vqDvezjDP28l9WHl6lfynFM2eCmCMw
	JJCR5a33KcUQGIWa7jK9PPiiF1m5MbzAHvUZsmnX3tDRXv/0c4ZFl7uGJt7TnDtaFLovicnt1vz
	qydP26CQ2+WzPdQL4WtTAS8BYQrsE7jH6DB0IkkclauR3d/tgXI2vQUpH1Bwk8jCV1l05D3Q5GK
	zUCLJHDBOpb++x6Pt63ZuBo3fVbZFgsqz8y+aPigtpjUVGMfQC4=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr32220457eec.32.1798638312733;
        Wed, 30 Dec 2026 05:45:12 -0800 (PST)
Received: from raiz ([45.251.35.93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm56117211eec.14.2026.12.30.05.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:45:12 -0800 (PST)
Date: Wed, 30 Dec 2026 19:15:05 +0530
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au, terrelln@fb.com, dsterba@suse.com
Cc: davem@davemloft.net, wujianyue000@gmail.com,
	suman.kumar.chakraborty@intel.com, linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2 0/3] crypto: zstd - fix truncation and error handling
Message-ID: <azUK4bzvr36TWszI@raiz>
References: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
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
In-Reply-To: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>

On Mon, Dec 21, 2026 at 02:23:02PM +0530, Mohamad Raizudeen wrote:
> Hi,
> 
> This series fixes two bugs in the streaming path of the zstd crypto
> driver and releases the acomp walk mappings on the error paths. All
> three fixes are for code introduced by the conversion to the acomp API.
> 
> Only the streaming path is affected. In-tree users such as zram and
> testmgr use the one-shot path, so their behavior doesn't change.
> 
> Changes in v2:
> - Patch 1, also releases the destination mapping in the error path of
>   the zstd_end_stream() loop. (found by sashiko bot)
> - Patch 2, clean up the commit messages
> - Patch 3 is new and releases the walk mappings on the remaining error
>   paths reported by Jianyue Wu.
> 
> The -ENOSPC case with an exact sized destination buffer will be
> addressed in a separate follow up.
> 
> Link to v1: https://lore.kernel.org/all/20261215064546.17004-1-raizudeen.kerneldev@gmail.com/T/
> 
> Thanks,
> Mohamad Raizudeen
> 
> Mohamad Raizudeen (3):
>   crypto: zstd - call zstd_end_stream() until it returns zero
>   crypto: zstd - Fail on truncated input
>   crypto: zstd - release the walk mappings on the error paths
> 
>  crypto/zstd.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 47 insertions(+), 4 deletions(-)
> 
> -- 
> 2.53.0
>
Hi,

Just following up on this patch series. Please let me know if you have
any feedback or if further changes are needed.

Thanks,
Mohamad Raizudeen
