Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144492;
	b=TUf314slc+ShxqJfX1r0LMNX+7yYWoI97UxS2bKxz9jDER8slpeXRFQok6C2+965G14f
	 twuEybmsL0fdOrTrLgDUMDrla60aRJQrg/UFoATxSHek4t6yduDbpOng/pQUpvS1tYLJ2
	 gJV5QSS6QFhElHFRQpyCBFcmHtd1Qn4YnqEWN1BLJyNrfOW67TqI316tQIZNHdK1HYA6Q
	 VJvsMBBIYMSkOBOj3ero8W39pqVSch5f61Tkta1o7sRNjlF41Vgm6kqmMWKETWfsgeG2x
	 1yMkrn8EPPy59ZHS9Onk4vncOhd2r3jxSsnm5mfATFh7R8TmQvaIyguB7VY+lB7Cp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
	b=iABKvBwh3FLMYbTI8ksI7dC2CTMWf7+1tj8issFo6q3dtWsL/tCEo4Nv+oZkhvVWSM29
	 5gAr4DHBvMS8S9gkldLNA0lojYf/sWvX4tb+bRR+uSZwvefFz61Uxm4Hx5oRtiLPI/q6f
	 6N5IhArnvhHDIsoGZf1touRtoyvTbZGpFduaqvhyXr6MWYX5hJqqTBt44yv594qOy5PTR
	 wACdKJTJRXcqNNIVyGWwrS2CipNqyF9fodyeyopI+IwlnV8jfqch+Z6MkQpmLy8U7pk5+
	 gRZJhc4iZRPfB1fiSyWV839DTJ27BOTdmG0thBYyakGztFkH6EUPE3XUmX/7PMguSpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRIzwq7S;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0971606A32A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0971606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRIzwq7S
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c513a854320so984040566b.0
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144490; x=1796749290; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=XRIzwq7SJudYkf7DoYXCBLs3lkAiC7O+fgaqidU3on62dJUHRS5hhYG/05YUyvRYAQ
         VyidRo2ZahauAd2sT0ijixYBDn4uKR0cgHX+E6dSuBcSA8GSrEz+PHS8+83rWmFoAepB
         qIj0yjqVhGD3fSJaFkdKAsEDBmAPw9evsj+aQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144490; x=1796749290;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=EaYs7Cf+kHBwO8A8uiJk0/hBwBHGIoZX/umxPuUoZAa+P9wE4DKgvxt/A0PQIZuE5K
         yat1/1Q8WuRXvyRUvSriWujmCscNMRrF+dXyOHeJ98rr3h8f5OlbbQLd84DUccTW8CoN
         uHfXEv3qDnLzI5uXlc/YPtY7ctfRbKG+Z/iaKfpl/8UzRgNNVFVVj8EeWQuA46sCRUj8
         yU8/D1nLDQbEgdavoeYFGM44WHvG08JuXE0a4zipocyrbW76emfxk/Fc9gabfvRBZHTF
         DHd0xrGkdSdbmV8eKIwgrFIGKWpt4rc1w7xCWIL9i9QD8WC3/WVsncTTSBwiM86+OntZ
         qBbQ==
X-Forwarded-Encrypted: i=1; AL+hErEkk20RY3PwmFyReS+b86Rh76qIj5B6BFPCPMXmW43peccaJD1fZ4oKtCr+03gpIrEFAKGvpuX5OB1bB/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2INzexLnfe+epreuitkclvf8PHrspQUnsF/F+tCy0BQy/uBUf
	buySOPnVbHl/1puB5nFB1OcnD71cEB8JovJa5gRmW5OaZejirpW1sm5pZgH2QeYvFRoUDILZdf8
	d8p+34jE=
X-Gm-Gg: AZFdTZd9mRPuyuyRKBPkaIpQvybeVGdrZplhCe8rP5DmagH/+XnvT0s0AfyvlGdfX7Z
	Y1S5nbYBi5TloqjaauwcPlUvD05uUI8PK5gXAOvB20cCp/tnybGdm1vGGyOTwi+pyqmfY/mRP8g
	XbdnO3vhUnb2y2AxRtPykmsTJyG45bD5ZTQQaNMTuRkp+zfN1kdJC0K8Nz9Ovk0Iri3MRYPn5I9
	TZf3AiiGMPsbyJD9DnMFUkiwbYvADibbluLEQmox8wSVBzBi7UQf3CliAp5/aGIY3qPgjGI4zjR
	8hwrKqaA2/VVdIj+5A6baUwrNRMalTbc6DD6uUDikc+ZXH32JDSAmVtRYIZeBl5kiQX6PTYkjZn
	lWVTjLZXAtryu1NWp4bIXk66Wb1o+HMFO79RcX86ltAdAlnrVPY9WwIvEcMr5g1N+e+HZkNgQq6
	KsmwGjJsv3DaS+4EN9JIv9N4L7sYxaEcrjxPtMO6uPKmz20QLsNktGnPy3lflRlEAf9l903cBZf
	DyPXg/TR8EkCWarA4fsNK8+EiJiBT2rC2w83odnCjdYsZLyhzBxCdCkiD+HBGDoVjGzbEine8aT
	Lfs1m0wzVO5ExPn8idffvzgKq0ryeKJPU3A//El5DC2EUO5kx1//mUCVUpir8owim0SBnTqYU37
	X4Q==
X-Received: by 2002:a17:906:2445:b0:c51:257b:6c3e with SMTP id a640c23a62f3a-c513a84d6dbmr2413151066b.10.1796144489813;
        Tue, 01 Dec 2026 09:01:29 -0800 (PST)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com. [209.85.218.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68a9asm1283410466b.30.2026.12.01.09.01.27
        for <linux-crypto@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:01:28 -0800 (PST)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51373ae637so926621266b.3
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 09:01:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1MGnMTkzXFXh+JCmC3T3ufgthgowm4WKqaENVAgj3ULCPTAuVeM0btyjkCBTViEudFjQwaOydWy95V/I=@vger.kernel.org
X-Received: by 2002:a17:906:4fc7:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c513a88a001mr2951081766b.19.1796144487380; Tue, 01 Dec 2026
 09:01:27 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au> <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au> <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au> <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan> <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:01:10 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4YRFOIhFpTTTTHaTUqsgkpLv7cOUx-aLfi39RHLxJAz9mLJ9-N3eNqFc
Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>, 
	Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>, 
	Michal Hocko <mhocko@kernel.org>, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>, 
	Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>, 
	Martin KaFai Lau <martin.lau@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 00:52, Herbert Xu <herbert@gondor.apana.org.au> wrote:
>
> Fix the UDP path to not call kvmalloc when BH spin locks are held.

Bah. I don't love your previous patch, but it's better than this one.

So I applied the one to just not support kvmalloc in irq context.

              Linus
