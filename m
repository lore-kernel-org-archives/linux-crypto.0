Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821169;
	b=C9W78qMiHt/AouuVbS1nduI+6RGV1tlLwpCjOxw1a9asKYpWmBTqRbsGPti61Y4U5/+c
	 EZ7f5TQfwtCvqkQuPQvogKOY2Du6v0msOhH1/r/JqESoiQFpLeeRCTP1rJtY/uO55/qz9
	 YcWTkYyagf8a2IPy5AssKUap804rI/ENcbZS08UinntsGsdD9ZXYt6BAGU2pxrwjAcyoc
	 NjcaO3Bw4FXtnYYPqDidxbGy8KnJn51d7I5H1mZe2NzlpWQPGNTKv1+y6y2Wab3qhaiug
	 MOhHMXZhDIaKI1r6rvEIDPANIIX6d669VJ4aeBcxJGy5oiOq5ZdaLcRwd1wdLuXYdSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
	b=MJDBZYTHevkQdsr81oDYxClMe/HCJsp3utJQqC7Gi58BVHinXUsXibsjq3KEGpwubCTK
	 GtA4nfuT9fGNLVJAbYw8sxddnOPdSXtCz3beke3Q6+M51jPbnEsTxVp07/F9Gkz1Usmnf
	 Y8cIgK0r/d5BVJ5i0/oTBzjoF2AXnmiEcpTEWZvpVzeRu/tVbMC0vHZfmdO1R/ZDCZT6q
	 eWo2j5u7H96R8Ed0ipWPBLQEbl80SlAlxAgd6hVpb8y3UPxS2BokPQvdURUcq5t8JqhM4
	 uDnsB0OQYctwrn0+AECBQksbnrpxONGBKF805wMKrkmMxGbdoUyZABQT00J4WI0d2sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyZlSmtO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98411606A333
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 02:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98411606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyZlSmtO
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so20761361fa.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 18:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797821167; cv=none;
        d=google.com; s=arc-20260327;
        b=OidxRFvBBQadBxlJoN+Yi0rI/nXyye7EckxfdDgYfp+FEOcwkwN985zZINZhusiQAd
         ptNJeN+qWnYs1rB8E13xwnz9NPrS4xtvdalgAovCR/Pv1TiBkNI9yZkWPsjVO9fmBDTt
         dySe/G7HHnNRDJ8t15o9aDptuHPaM3ho1GynP3fmVugotCekwY7Bp6Rq2oCEEn9Blip3
         i6OnEYtSdMmzP6mpOsRaKg79MuZaZT7SUXtXmogbUVQsh7oRiu+HAiCaBWF8ul6d+IhT
         OJAJvEeP9S8Iv4j6VPXRooAHNCMFbaALxrCyaTZ+D+xXKDmKW7Md0WW7nMfkJ2+0IYOn
         FnmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        fh=jrkrnRng/sMKuqTpuZrjgd1t8O595J30Y1ryr3sqfxc=;
        b=RCTFl7/5L9GvKF4kfnA7fRkyjviscywl4lDLVy2jOPKg4Hx6RXeJyvBHR8CEu8C9ue
         qSyiNnqN8dw9rOgEVEDjzkEG4hRbH+ZgUW4brMjw9qBXIgcKZuDDmOmuVPTNx4lEozzf
         Yu2tSKtCNzVKf5APdQckSfBW/6o3M4w45JIM5B537jP2Em5pqBN2uHDBPKYb43N2blIi
         tQAGpmVG2sTnDiBedKQuuUtGJ8NPyim0LvcONQ5olK8DJ89E/H8K3fy40e6OVBA+vbUX
         17WK2ysFFYoyuRUgJ18TZJfF0loA2w68fOiAqLnD6eAU5YMfuNGkn9tkDtEuMPdTo+rm
         WSBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821167; x=1798425967; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        b=CyZlSmtOR+SB0i9XjCFWBqyRHY5z2Q38WHyELrIUBJZIzak3k6E/jCs+pMkVM9RPOz
         dE77PJukJG4XF0JeimBmog49P9Dmbx1sjMWQazBeUrsjxw0JfPyRYIat2tM92ERyJHeb
         I/wFg+Uvd6AWLTzG8NfSTPQ5og9D6zUcogD7HOoXC9Jdex5jEMDeia3i57U7xhJko+uN
         c+ySq6XN+QIcXGexVsjjAna8lQuJvItiEJWcsMDp3YffOw7jRKt+ZwfRrL+04e7ETgR0
         ryCGs6RMnXMl1MPo2g6bi3bvI96pdYAm0dIPT1yTZ2FEyRhzW60bjvEMxT8KbLd8PqkV
         F3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821167; x=1798425967;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        b=FbtDedwkVabflqZz/EACuFc0s4vK3O8fFkc4ebBcIVq7Ksc43KXSAws2sWj5Z9vOgX
         C5IxgE+d5xVxUOiS/RxPAHPCidkRbZxxbIee977ozN1b10sZFjS//01opVpcZu+JAMSK
         Tj82evfURBK88zRAz3lbv1rh2rHr2ZadkZzvF66u0N4gdMg5NU8ss0GqY58LskAt2xHP
         3pWpFWHUZ8Jz1dpSJKTkF21ObHrVqQRJ32AbWbXET7BLR43AF7LYE0nY15guYshhWVIw
         x7hg/inKqRqomgW4hSeEpbT6wqekp3j1tkhIXkWgKKAAF8Q+1+lVbgI0a4ZdSt+mG7G0
         knLg==
X-Forwarded-Encrypted: i=1; AL+hErGDAChV0SFqPGyebWsfn/VHLY1URDWKgHG0Edw/PSoUdCN2YWC0+9KE+tsPY2y2Xpr9dp+TChuiOCDUtFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5euO1+qY9XFvYMJwhhwgTqdhwmpd7A6JPNfQ9G0uX1Bfh8v9M
	8QGm/g9q2mGXp35Bvnn3Tb53aaCdglBcqGOAj/EqMaTAeQeKSnzTZ+w2GlrWTAbnoVGmYS+VOtk
	VYkxJlTQxtlIEVCgQ4TvcDWtVC9vVWxE=
X-Gm-Gg: AZFdTZePfS3Gy7lcYYGQliSQ2ceOYFu9xvXb1LW3KzgS+YaLK8B7gXDcx7V3Tx1sqjY
	opDEPJPA/SskEvqJczTC7p8NjasAnlxpWL72GvVa7EQn2EYA4Ut7qIlSE9ta8d22zIHarg3rJwo
	ckXaCTE+4OgyS8VtQH2rcOYBJydAgWTkxFtpldOOpbJzb9jVOPV6neMzHA0VUcqatsvKejYkB4J
	T3Pr76Y8cwgrScvB6G4eP2q/Evlr/K0cwajaT8Q2Sbnu5bL49rhqQfds/tXxGcjib70OOTjY+od
	cs0k1i5/gCXFdZdL4KsCSZmFl56glyAwd/D1rXZzoCq6ydphDYPTVhKOnZJ85DGImSs3LoXVf1m
	cMYvfuifd1DHhyYPKYRW7eqyFCmgQuMidNJOoKM961rvA59Ahxrvq6M80DQ==
X-Received: by 2002:a05:651c:b27:b0:3ba:b042:f66c with SMTP id
 38308e7fff4ca-3be730edbddmr9830611fa.15.1797821166437; Sun, 20 Dec 2026
 18:46:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 18:46:05 -0800
In-Reply-To: <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
References: <20261218023826.81764-1-fanjingbo1@gmail.com> <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Sun, 20 Dec 2026 18:46:05 -0800
X-Gm-Features: Aa3M54oBzcTHZKAr1Yo6ukz03QcC-QZLRtIJra0YnOQxhbNbNHoJ-z1umfJ2Gwc
Message-ID: <CAEfkMD8+LbP1G7zepv2CD-dbmRYNkyEBFXJb1q8CAC3J9W61Fw@mail.gmail.com>
Subject: Re: [PATCH] rhashtable: Serialize table publication with walker registration
To: Herbert Xu <herbert@gondor.apana.org.au>, Jingbo Fan <fanjingbo1@gmail.com>, 
	Thomas Graf <tgraf@suug.ch>, Andrew Morton <akpm@linux-foundation.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, linux-crypto@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 21, 2026 at 09:54:42AM +0800, Herbert Xu wrote:
> Please explain exactly why this is a problem instead of blindly
> repeating what KCSAN says.

If we pick the old table, the rehasher has to take ht->lock to
invalidate walkers and queue the RCU callback.

But rhashtable_rehash_table() can publish new_tbl while the walker
holds ht->lock, so there's no lock handoff from the publisher.

On SMP Alpha, even if we load ht->tbl just once and get new_tbl,
list_add() can read a value of new_tbl->walkers.next that predates
INIT_LIST_HEAD().  It uses that pointer to update next->prev.
The mb() in spin_lock() precedes both loads.
rcu_dereference_protected() omits READ_ONCE(), which would put
an mb() between them.

On x86-64 I saw the KCSAN report but no list corruption.

For v2 I'd keep the locking as is and use
rcu_dereference_check(ht->tbl, lockdep_is_held(&ht->lock)) in
rhashtable_walk_enter().  This also covers both updates to ht->tbl
in net-next's rhashtable_flush_and_free().

Thanks,
Jingbo
