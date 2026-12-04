Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384191;
	b=H0Ktqonx1jmGN9r4RXPkrTCLmu2NdHVcQ6SIGD24n9V2BhUTdaKbE1H+uMLBflZfhLVq
	 7FpE4PSDL+eFDvt3gRw8zLLge9TjwVAccxeK2WxnvzOUzTgJElEfsT3WlikVeXc781vSI
	 Byq8zdqVtfVVwV+vw5GAmrpR56pRvNog0TpTC4IcXcIEZ2B9kBCvlAU1Lsl8BqQ8NdFL4
	 DvPndofScNbnyGWjFqXWDVZPwzuYIUsXLUn5zoULpG8VL4mgIvR+yTDlGdvzvP6ZOJE05
	 W4gcf7i7wGboCNSxrztig+3wMxsF0fRAKgD/BM5XXubAC9gikP67id2Ddm5RvpXxH5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
	b=rEGdyHwb0Tzs1VspF+uqm4IJ/REncPtA1pnyTyC9n/Uy7V7OE6H7Ms1rUbpFz2+odOkz
	 QgI4r0DhjuIctDqWCLj6t7g+1hr6Sg0oNtYO5BJQaWDcacamAgWoxqK4aLUYKRjOXg1L5
	 7FPAEiaikDfAvcOD83cH9qjZ4luhrjtlXwSeGPs1YICjEoTPMeu/OOjZMBgi2A9kJpLD+
	 nu3Sh7Nd3UozFUBC/oww2y7pSa+zjwBmJ6znjtredsdrn4abaCQweN+jmDHYDsMayTIuR
	 JJzow0EluWwREzcges4+ZyEW1KCrktnmV43/zZffJJoirj6BL091efHZ4ZSruJGq2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BOKNfR7W;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ECA606A330
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 11:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ECA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BOKNfR7W
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so469396f8f.3
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 03:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796384188; x=1796988988; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
        b=BOKNfR7WgMqacekyvxmqUP5u33w4zbgi/AeaqcmtxycUKMhRnU3Fn+WGSNrg03GeVu
         B/yYDyUU53EMbNcKg/AkzBmcKr61dxalxbpqwISXIUs7aJ4PNZtf7hIDtzSKqRjGrkYB
         RERwEeGuPhjnTA66epi5leETETXXeMl4CjrJL9I5qmlydTHeM+UzYUKVzlfgMaSFy3u5
         qv6PAuAh0H1qv5Q4prwkr/lScI68YUg92TpwQmwKSWAeVBpqtJjaLP9CojUKY8KRLbRz
         4oPbabORTAiJw7HBHhyAcQyxRkWAF4yaegugvlhEUTjjlpXysaGeoWymf90FbStxL8my
         Sp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384188; x=1796988988;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
        b=EX71UjP2HkEUUPR4pHsecUIUCWamjPcZFE986mC0k03l0fbp0pcV80a+ld3ZsHKMcN
         oDUmQ9iPwFYBqyBdqG42KKlYA6wlb2TRjqdwno8BmzqA9YY2vRHxLTG2RXWsZ7q0rrZS
         BDhB4CzknugWTmrAa126yKyGrHnRJj+2d94bGvqRlSTr6rOrq0UxsyIJxFq6ld/FGUQR
         HaDPRR5ivdf5ExHBKNCZ512dkCRkLFy2MKkJXXU6J67pQFAARmBVekkz3ko8QsHkTl+r
         dor3hUPtatncKNrPPSZw8iMHghnLPBRwEKNR7FqZYatIYI34GjTVb9jLJVtLIldPqxQ2
         OHWw==
X-Forwarded-Encrypted: i=1; AL+hErGWmEVwXhfx5PftjuHNoYdX8Jj0sHQsYhfw20OtOnOKd8PqYvGVvuI495hl3X2XcvdVVsFY/WJXIim/r0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IB8/aIP9iP5I9xmNDIvmK7nQhNyn3Fg9SIPcWPY972iB3Axc2
	fqnQbJWnjD/ZJUqwwtvkowPKMHhxoHCn5J7W9BtNL4x6LgxC8GzR5XtCwF5ecFAe26M=
X-Gm-Gg: AZFdTZfanWMCX+EtMNYvUgG/fWpq7I8qMw9WXVy/L5eTz7v91EYwT9G6iEO/ximDGwX
	D/msSDDf8t8nzWgUSngEwlckZcPu9wRVVRQG3wfjfTIhzKbjDueMj7HrD23Slezk2GfR29kWOEz
	t/rFvqnOe8iG0D3q4iOpGvJXjxu92AlNJi8aaJlB6I1d3PWGIOtiR0SqG2OnYH0NOc1ubAxEod3
	umuOj7v1XITiEj2f9hFI4lRLziNSw8B+6XwtR4Ahq0zuUfVBdo1UZEDDWfskm98BeEY8T5CV5P1
	IAf64o5JG1oxn6aGIimzt9t0wfzyj3ih+GRyzg8ONd0NKHjD4PhNZkf138qQlXDeVdffh1FluFe
	60xBEPQZzJWJZFrQvgqVupJNjkzQkeRT508YPIsUFCo9Et0RpkhcQMwZr08n719BFS7J0Ml2+pM
	nJx+2QO5hw6OLqY0Gl+aArsI8H5UK1L9JJF2HsBQ4LHGTo61atuBda6F9dEZQYxAGIA/BO/X1pE
	QtTslP73qZGEqMJBTMRvvy2sH4dt6BwDv7SRCEHb5KOTNQQ2nxWG1vT16gnQqHIEdzinFEtzY6s
	2+rszGUeAk+8+9ehYg==
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr3498312f8f.33.1796384188350;
        Fri, 04 Dec 2026 03:36:28 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm3827752f8f.31.2026.12.04.03.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:36:27 -0800 (PST)
Date: Fri, 4 Dec 2026 14:36:24 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joy Latten <latten@austin.ibm.com>,
	David Howells <dhowells@redhat.com>,
	Robbie Harwood <rharwood@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Subject: Re: [PATCH 4/4] crypto: asymmetric_keys - Print the correct offset
 in a debug message
Message-ID: <axKluHb6KbEVHZre@stanley.mountain>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
 <20261204-crypto_trivial-v1-4-9e0865f6d9ff@pereq.eu>
 <sashiko-outbox-249439@kernel.org>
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
In-Reply-To: <sashiko-outbox-249439@kernel.org>

On Fri, Dec 04, 2026 at 08:52:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: off-by-hdrlen debug offset in pkcs7_extract_cert()
> --
> 
> commit f0faf0419a12880593a89a85374f99bb1edc3463
> Author: Dan Carpenter <dan@pereq.eu>
> 
> crypto: asymmetric_keys - Print the correct offset in a debug message
> 
> This commit updates a pr_debug() call in pkcs7_extract_cert() to compute
> the logged offset from value instead of ctx.
> 
> > diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
> > index 7f00e45a33cf6..c5dd638a50fe4 100644
> > --- a/crypto/asymmetric_keys/pkcs7_parser.c
> > +++ b/crypto/asymmetric_keys/pkcs7_parser.c
> > @@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
> >  
> >  	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
> >  		pr_debug("Cert began with tag %02x at %lu\n",
> > -			 tag, (unsigned long)ctx - ctx->data);
> > +			 tag, (unsigned long)value - ctx->data);
> >  		return -EBADMSG;
> >  	}
> 
> [Severity: Low]
> Should this subtract hdrlen from value when computing the offset?
> 
> asn1_ber_decoder() advances past the tag and length header before invoking
> the action, so value points to the payload rather than the tag byte, as
> shown right below where value is adjusted by hdrlen for x509_cert_parse().
> The debug message therefore logs an offset hdrlen bytes past the tag.
> 

Sashiko is correct.  It should be
"(unsigned long)value - hdrlen - ctx->data".  I copy and pasted bad code.
I'll fix the other code too:

Old: PKCS7: Unknown OID: [39] 1.2.3.4
     PKCS7: Cert began with tag 04 at 311626400

New: PKCS7: Unknown OID: [37] 1.2.3.4
     PKCS7: Cert began with tag 04 at 57

regards,
dan carpenter
