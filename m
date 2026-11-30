Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796011356;
	b=oWqMzLmbrd+ae2hjFvt3o0XaK48HIl79iRMhx8hZ+SxgMhU0O0GvTf863I13N0FWF6MR
	 YwuqlwxxVl+t/DZq4+JK9L1KlW2Q5EGCxWvEx4Y/pWuacgD7cIj/JkidMUPw/Jd6OfEFo
	 5ukGVAYVJVaRtGgG1YwH0p9WLfjLI0ZMTNXO6s/GGsTg2fSDlVmzMJeFT4x6CiuIwTNH/
	 mz5WaQ85LDXsFtPoZ5sLQfOeyHdpTSuHsBJui50CGARfNxd9Zp/qT994DQrXtQepBOsb1
	 mVOFqnpkYPVO02/X7qlYnfAoQb3eOj5uF08SCotDvBHPWkaPk4Cigy5W1UeJzDxRTkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
	b=VqYdnSfoduHpv9AtCulR3QiLjPQn2ZKvaCMWHtpH27Jp4ySqCtrxosEt5gUn7pV4z+j2
	 36fbKX+id/uUASlX/Zc4K2w0/wfSlKCRgshutUPvcOrffKtWy5GgjHlNbyZgzTUGPVysX
	 pvCH87Zw07YPEjHmgrPFSC0OA4HUu+DgQHPd2gvLnepUCO+i1QQKWhANNfP15i5OIg7Jl
	 nF+BLybcT2mHVZrvZ4VA9oBGNeNGejeLkvjQ6ZDrewugISRCJOx8gMrKoFJ4agvVb4veU
	 oZTHWQTVsdHzN44/JlRTetpijQnbipTnOYn9DtEjJiSrc1UNwInolftEi90fXH5LOSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMO0Au9G;
	arc=fail smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F146606A325
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 04:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F146606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMO0Au9G
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so85772461fa.0
        for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 20:02:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796011353; cv=none;
        d=google.com; s=arc-20260327;
        b=JB/kpMxbypk6oYXfPJ1ZENsNRmU1DDr6l8z+rQYPHucRxoWbE1PLsPTcPHQeY5j2oD
         KTC2YLdBfazVmAn9Y5RvjJLbAzORc2gvg3ZBL156admwj6dWvozb3bRLoWp6bBr459Jb
         8f/5ZWZzngPmFk+NXmWAJrtEJHncEFCKJpPEPyLpecgiiUHFRRz+b48i0KIOHRI0aXEN
         HjISf5dAK3QpI3qT5a8a4xtIGMiyXKJ7UJQGz7U/rPosPXYYphJitJmPYy7EwDa8ELwd
         cVBSRm31QPyI+V6yQsR4B35bdeyRIeGnxu5ntBLdFcLaddvxwX0f+qFzpuibMDz0l3w0
         yVSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        fh=eq1vW3TzLj93tQlXX9OvU59QCnblMwMyEjjG2DjfbCY=;
        b=hcWsfwFquS6A3vIYkbm0vTXIVHoGZXRt7HH74JMPyEI4Fev1oPtp3uyysM9AtoHSdX
         oYDp2QSG5kw42JZktwIvYOZYoIYcqqHmuKsFxJ8AKOyC245GAsmRPLOvDlFYaEklTu1i
         ab4Mn+us7xsFybBuZgTUAE+FHd9lRKecNzx3Y+39+jkWbc5XSoHwVUotBnEmi7nB2PHj
         NJBxHojWW2w65nqmI1o+bPz0TSu6TIPZAWzZj2kchvO6MISx6HHfKxgPce/kk/RTafE7
         rQmKcNWlvBRSDf3bDE1zdsCDV7ajir11/EUpdhd4+YW1TUNrWAuA2940eGVk3ZaUJqlH
         Wieg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011353; x=1796616153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        b=JMO0Au9GQy86YcpQlQ8ZRaSHQT2Y6x5z6j7cSw4/tHo4G2TL8pDtKzpwy6OycHq7Xe
         Sj7YT0sO7Haq1CrulMZkTp2sZ5N8W1jpKQTIXy1crM6IN756MgV4KKpNb0hitibMMG9y
         Ggw7jVSCxowovnIwJuyJ10KW+l8jW2hO5WC4rmN29sQm+h+e1K52QW0F4Qpt28YqOd8d
         k5mkUvWIgCT/8IAfFqWMJ/FFZ8aGYUaSTgEwj0oeUYu06yLmN0yh92tBG9jl5o6gB+Ti
         WuZ/9yB1zLxER2z0VA+xFhHCtuvTXF9rRpwrgmec4fMudK12EICdvNmRV24PZWRYNZNd
         krVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011353; x=1796616153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K1PyUFDqQkWb8lwb4LV/P+fdLeZg40BPGIwqXQy7xR0=;
        b=PeX/A2gIizL1CVHrwHMB1Ob/jAr2JoGX5DJJfbgpwK71PMQzEqGzom4dIoPKD5ng2L
         IM9Xe0U3uFgQkHAFaTDOHAaER3TeA8GnupZhrXGOmtC5hsX7QnoxabUm8AYwHjVrf6qv
         4CGnhTSEBLB7MMoJLNMOgeKDETNQD1VltvzHPx6YcZtyPHkEDPzMaQXI/Icip9dIv/09
         yoKdghhOv877nYfudvPQyKkO+7nefzcZ1RAQShvmnEgUqgVwFZL3M1ThNXM58uRlFzhM
         A/6F74lVL5Y+qG4v6udpSxr1CGZRyKs2n1AKf7kBpSVOszLdWv5tJvZTDglu4rY0IVKV
         bzAQ==
X-Forwarded-Encrypted: i=1; AL+hErFWlCy9QgNC7cfhdNqUH4H975CQaXjIGl92/Z0TXwJxomGBHgzg3ZyytufIMXRKzFQzSEGKxAobbXbQR/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wc6mN8i8z/BMDhUyFXLwn4uDzcz4+Jfu/d0HKizbaSDyek9MJ
	NY421m+8smtuXBYVUOvz2slDcETRiHG34nebJoWL4ERnl1h5vin3vJ3vuXvg2AhxjanGREuOhJv
	/QxlMOiKLFLE+TrtlfnjpLdvKPmRviKY=
X-Gm-Gg: AZFdTZcuzxkithgfinO8TqLJAc4g/qs88oSTLmQtWCeZztTbgxTbICPPfq5HhE1KTWX
	aB9RONaV0k+pDI+AjjyhIK/XT6q87IobzH6gcT0FC1If0rm1MaYxpjEf/iVEqtM52ZaSEzYnu6z
	gikCSquQMV7/T1zY5YfNlr6I5dUKIUTDbwSJY1wWn+ycMfTtLMZD/HvJjyjHrpY/rrxUvhanhHZ
	Ut8bRW6l2KGWkY+s6sBrLYnhf0y5NWXX0ObznTKv3j2HdkSr2/Q1YYT7H4XhKH92Biq0ZZ5fL/l
	o4uuhlLyTpleQJ65uWB1PqR5WEoM9EJu6+2og6BM+4ty3L4aUODmRet7m6Ou9UuKY4s75u/kJhU
	zmeBrmRMIHgwJCaJxVOSnECg1mi439rakfwVkOMQZMJ9Sm8nJqkElhHxovg==
X-Received: by 2002:a05:6512:224a:b0:5bf:a287:dabd with SMTP id
 2adb3069b0e04-5c1bc801218mr9570308e87.36.1796011353178; Sun, 29 Nov 2026
 20:02:33 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106072412.7909-1-kanchanapsridhar2026@gmail.com>
 <20261106072412.7909-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-202709@kernel.org>
 <CACpmpodxjJ3ZQt4xOsWfWQNjgMtPzKx0oGMy+mJTU1wxVWdMUw@mail.gmail.com>
 <awQCFZSSng2LLGnX@gondor.apana.org.au> <CACpmpocCqenTNv62dGoeSLP2zs-AXJYhXM-tj2cytm4zQTj1cA@mail.gmail.com>
 <awafBxDtUoIQW9iR@gondor.apana.org.au> <CACpmpocWW7pWGYiF==DupmZDB0-jETu32C3-9NYY8nssKcDm-g@mail.gmail.com>
 <awfGfqMK8FfrMNvz@gondor.apana.org.au> <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
 <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
In-Reply-To: <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 29 Nov 2026 20:02:20 -0800
X-Gm-Features: Aa3M54qHUGDMPm6fFnNy3-MFpd_yf9d8MemkPrO2GhjZbMxR_XMMrfD5heJLjqc
Message-ID: <CACpmpoe7MWgaJS1KVFqxAS_xOD+cY0XY6Dz8dEmZGCQ6kw6p6g@mail.gmail.com>
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, 
	linux-mm@kvack.org, davem@davemloft.net, linux-crypto@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:45=E2=80=AFPM Herbert Xu <herbert@gondor.apana.or=
g.au> wrote:
>
> On Sat, Nov 28, 2026 at 12:41:17PM -0800, Kanchana P. Sridhar wrote:
> >
> > > Also how about moving these API guards into the top-level compression
> > > and decompression functions instead of in the shared path.
> >
> > That is a good question. I think it is a matter of balancing between
> > code complexity of the top-level compress/decompress API, and
> > encapsulating some of that complexity in acomp_do_req_chain(). Would
> > it be Ok to address this after the patch-series is merged?
>
> I think we should do it in the patch rather than as a follow-on
> because the same problem will affect the driver-side too.
>
> Either the driver will have to do its own check or it will run
> into the same issue if someone decides to call it with an illegal
> combination like virtual dst + unit_size !=3D 0.

Sure, this makes sense. I will add this in v5.

Thanks,
Kanchana

>
> Thanks,
> --
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
