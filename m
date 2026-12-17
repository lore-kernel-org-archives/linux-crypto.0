Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797546717;
	b=j6n+3yrsIFHpOe4/Hrcwg1Q3k23kJFrRXWsSsES5+64Bnzy6mLRJqbg25HB6H6YYJlU+
	 CcAFvSozaY7DDKZ2RHoF7ZJaD7Zao26fklqt8ChtL4TmEmGGrnt0WlxPlQ8HmiCwWBOZx
	 quAh4FZ8fMkJSWl36X2V+3wBmnBt6DbiO+XG28q2wEZcz+0lPMOezEU8hK0wkdrM+GYrT
	 brNQ9awslNLtEp2d3T53dtcLGLCW1uwmh1QtQY2ZV32i7Q+M/vMKDG+1Q2gAc1s69ngFA
	 I4I4jrIayVk8DbcV0oU4Z80DYUn5BShlxXgpzT0dUnzN671vbFht4DIlxqJCHsnkEYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
	b=b4T56PGeCEZn0OR4hUdPlHYICkNI0zm3D1DHu0PbHrcPHgkqB1hjxwPcRSp3ghJFrCaO
	 n78j/6qePWr9HAPwUW+ZHdLk/OcOgPUa/kn1w04E5yPpF+MFluz+1U3OwDCMbpjYPukTk
	 MiVuFWqyKSyON8ERxzSN4WVwfozbBOIM6RYzLNDkk5jtU+jO0AVdva16mEdtpWkfYrD5S
	 MHSCegN2CQk9EnAYsFElmi8kqlPixJ9yPSCr3JNPw4zNYwYBKAsLE5cBdqlFAVdyPrEIX
	 VmHXlVHzkPLGPc6rpQFjX1YA7lyp4cGHN5gvPxovlkvNB15HTl/i4trGusKKmNGNGfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6ze8Gbf;
	arc=fail smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55754606A32D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 22:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55754606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6ze8Gbf
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1973473eec.0
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 14:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797546716; cv=none;
        d=google.com; s=arc-20260327;
        b=Di7xzYcj0nkqJvTecHlhlEQIP++n36Tk/tCMj9+y3zWEdBEdKXg6FKheOC024X3RU1
         eh/99kwQ4lPSiKISZEiiHy135KrdQLtdbCk9xt4lU7qX1g5iFzPjPOAFs4srsSrnNN1m
         +G2J/GvNBaN/TUKd4FXSi4Frkct4ZBEULrUUUvAvBfIyH1hJWNwUuX2ajMYu0Cka1w08
         S5AiYGMRiwbh+9pTxLS1DE9tlu9h9wbb9cGfokMzn8Xz0TtK3stSKqZIIOqCLrp4Teo6
         ITGQo6d23q817p1WxVvFL52wc0xEZ+pvKodhY0lrBrnFsLB5lXp9IZ99hLnlAUk/qmKQ
         F0jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        fh=4PPw4jnsZOk1bMzC2U7vRuImaagq51kjf/GZ7VA02e8=;
        b=LqbQZ/LHzcCLAVlq8+uUOlw+DPSU2NSc8ke/FdZTu0IcPBoJVs+aRLpd1WpGIuyc9B
         mtT72jJl5Ue2upd7Jwj9BT8b8kzgpsvhm/FMzK9nuLkjMtuuaEGZcO2a/VD6UPeJYyit
         gE/E9t/hy8EbuBlnnlrC3hO72TY3ZIWc/7qsYYxWtVLRxuowjr5KeoEzHOvq6RKe4I95
         7NfYB+YsN10S206VwXNVasjKIvdMoL3w0eXd6X4JybGK/pRIFsA2ZYd6R7P0m0X5nWt9
         QaPGRYDDO7dKnxTQNBHathJzaR1uDH7YQe6B/dHfOe3O7JuqOTyVyoIOI0Iuo2FKXqwW
         UpXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546716; x=1798151516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        b=o6ze8GbfDvgA0HYs0dbGWx2iIoL/ApPN2E9KIEzMLq6vIPO3QbA+56fI9ZrZNXri8O
         O52grlidjyubZNq4bTbWnzR3jvNIhwfCA9ZbG+LSsBq9xWEBc6dVZH8LD83+JVjWCG+U
         2FljB5vrHNmIrbGTJilyCGoLILwfhWF3j4gMqhG6CEBG9Hty5fs3/dTEiVVFVjNZem7J
         7kQL37vwjtfsj/DXLK4DV9iXU63WWZbYBkh9D5eBKspBt/uiWoU32+OsdJvXHHHcMPE+
         AWVKviQvpV46NS6DMErsnjzWHJRDdzW1sKbZsKEJC0J0JMjMLW7IyozHoLjySZ8X+qBS
         zcXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546716; x=1798151516;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        b=ZUg3XQFsvHk0c5sGUmtTZpIjr/O61LoM/d272d//BMJwm1te5m200pDojbnQMkAUw6
         ZLxlsi1EfxsZ2xDatHNUQlOTUK7GpV6da2q9Q2UCyvqI0PVwa/yoQnqVvW1Bt6FoKMDr
         VLoC1eTKJIJ649Qw1Pa01qvsUMN0GJd8cFQyZItlfYSoiYcJ8yXHQgKrJKtVz3yCTsu6
         +YMZySR2pl8M5FM78ux9fGH21bJ96UJhP+OjcvOGrkwiwb+jB9GHlhv02jSiINC/DjSW
         nyhTCMTVyIxZBTwrubgJrz5RuYPXm0aVPxElcvgkoMLoyJmZmkWkex2R4biiGPsb5WPz
         cgnA==
X-Forwarded-Encrypted: i=1; AL+hErEi6XtiP9nQ95Z1aamPH+Borb7alComOaqMvAa3AK1jmwEBQDaPCt2MvPaSBuwMh4ENXkzJmKhX713Zldk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGqgYVq1uc5sFy/Ny/4eskEifZK1yl+c0XmdYRyL9jI2k2FsbX
	+bArEsSohwVJesRDemBdZt7g2GtZOBrcT9RsTfIBcLj3fWcr0VX2Cqfs+zs6YjUuCI3iajED8mA
	eJkGHCH6pkoYol7t5bkGiAErbYIL6R+wD8kB2urZaNg==
X-Gm-Gg: AZFdTZeZKsLhtzsxpbM3IZPGLLwK9dlNVkD6lkWH7sBff7SdSwv1HoL+OEP8d/ldlwV
	t3Nw9G+JtOwiejHhb87KwfYSUiS85pTnbOgu0Evd5B3+f8/lvW3LffNRZ2df4UlOtJIk/b9Qsp3
	ZyWe2f1ehaJPpmkoHhkL7tJZ5WgGWl4qDPY3NAn3dzgzTkUI83rhMoalp72heBg5quiotXWWlqt
	y9C+O3Q+uhYqC64sS+fGW7RUxm8DKWjkTE2CKDi7RKFmdxO1OxrVjCNWpI6oFjwe2dfjsVEV45l
	iDRNe0oMrM70fROtXoSJaO0qmCbuuc0B8MgxMEKLO6aElPQl2omJhyXgHwFVxFl8N79D5/WO0MH
	ebvQ9igeku3DPNEi22B2vtM3+m/VnyhwO9uxbiXvNtLZ2xIvN/3B+hUi5Dw==
X-Received: by 2002:a05:7300:cd93:b0:386:b429:fe0 with SMTP id
 5a478bee46e88-38a725c3ac6mr3968135eec.16.1797546716349; Thu, 17 Dec 2026
 14:31:56 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213063400.1522688-2-oss.patchbox@gmail.com> <ayPBxr2b7C0olw8S@gondor.apana.org.au>
In-Reply-To: <ayPBxr2b7C0olw8S@gondor.apana.org.au>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Thu, 17 Dec 2026 17:31:44 -0500
X-Gm-Features: Aa3M54rRB46s3iruJ7O8wBH2IjNtlZimD39fmGWWlnFVmly6HXAZPO2C28uQmr8
Message-ID: <CAGG=RgD7TW5wcAksyrz=WORWqsX_V5vxczuRunV+6fjXHFYFxA@mail.gmail.com>
Subject: Re: [PATCH] hwrng: virtio - use the virtqueue passed to random_recv_done()
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Olivia Mackall <olivia@selenic.com>, Laurent Vivier <lvivier@redhat.com>, 
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 at 06:04, Herbert Xu <herbert@gondor.apana.org.au> wrot=
e:
> >       /* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. =
*/
> > -     if (!virtqueue_get_buf(vi->vq, &len))
> > +     if (!virtqueue_get_buf(vq, &len))
>
> How about adding a NULL check on vi->vq and treating this as a
> spurious callback?
>
>         if (!vi->vq)
>                 return;
>
> Who knows the host may be trying something funny on us.

Thank you for the review!
Your NULL check prevented the crash in my test. It leaves the used-ring ent=
ry
pending. Using the callback=E2=80=99s vq lets the existing ring code valida=
te the entry
and report an error if it=E2=80=99s invalid.

Would you be OK with keeping vq for that reason? I'll also drop the stray
prerequisite-patch-id line in v2.

Thanks,
Yuho
