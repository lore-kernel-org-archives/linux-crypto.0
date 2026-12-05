Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489849;
	b=V0E8bdIrce6exsgpe48Dx2wXd/yjw6jpp7Ynrsw2iJiK44rpboEjUal3o9fclF1Uy7yz
	 THxPtr/oz7RTGlxBpBSziG5QaH+RLTdzROIt9X4KriQuqhV+myHQ0okUOYDg4fdW91+G9
	 UEzVOnHlEKpmgoFgaO2GC2qb9+zmOgh84Tm7aS57cATvXvD/zy+B5gRuh7523BqwJ0nxo
	 ZpPElI3tv6PXbcNeBEzxU66b+d6/+Eg1htBzADXV9ztaEpHrsz/T1/ilO1yIi4RCcvul3
	 cqcIvloTndH3qlIQhNZu39HHpHfArrzJmbLbdAM1fKdh/bPxqjpMJ6N9KRNU9n0jR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EisiAMM2mka5WiTqdV7O/GedS5nDQjY7uTmQ1g/Tehg=;
	b=M3oDIG/qkpD0htEXBKZOaM8cyPAyGK4Z0KbHzs/PjZE6QatBdjfLUsjtlm5sYAoxcjM5
	 VYpHsu3yklclTvFNw6r+2Q6LSZ4FRrXubXywv3Xxr/UCIfVUccXUhmOm9vhf7d2nN1apn
	 6Fllp6z6JqHO7bZKYkA1xhns4XIxfV/R0nFBIxQMLMMJxN4NdkLHMx2P0brK4NUgakKtt
	 L4CtUMW3QtG6a4rW7zoj2NbYZcTMBOyVX6tB1rfZttQMlSdQex5JKMogxLmmVDshmKolA
	 iXDpR9z/jqUC/SIDnF+bziKQX9RhWUhgtcDsiSE8w0EGcBJp+fugt+L2qF6Bc3n6lrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsWT0TRZ;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C555606A31F
	for <linux-crypto@vger.kernel.org>; Sat,  5 Dec 2026 16:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C555606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsWT0TRZ
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b00573377eso10832321fa.1
        for <linux-crypto@vger.kernel.org>; Sat, 05 Dec 2026 08:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489847; x=1797094647; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EisiAMM2mka5WiTqdV7O/GedS5nDQjY7uTmQ1g/Tehg=;
        b=hsWT0TRZ6fcdv7vtXlUGeBcFFihgaI0+NoQIA2vIpqcE02x6XzEtn1DsAj5Sd+WS4i
         1uq9EDtyC3/3m47fPHe11fo9NK1i5e9Ge59Z1NgC3mKhZiE0S7bZ5jnrBzQQJFhxHCOm
         ScFbS6EbuS/cdWjea8Z8k/qX6bjWyN4NKtmsVsIdF0WCV8FTnfOjnI+fGjKgb9cmolxt
         h6lHi9AlNY0mYfPFOLqgir0cmjnOCQdVEGp00ZTDE6rWdzksXaMS3oS/MyM1SR3vAErx
         FM5yy3iEi06tUiCue1hychCKNy524RAm5LnVvcnrOPiM0s1H9V/XZQCB9JcsVrT0m+Nd
         vLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489847; x=1797094647;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EisiAMM2mka5WiTqdV7O/GedS5nDQjY7uTmQ1g/Tehg=;
        b=gNeTBJq8HiYHFbSS5UnbADQ/+P1wPToo8XosiBDW5/6vFGeyRk2ggreRfg+Zekdq+P
         3NKRyLH9SYtP0UOE8ybG+nbCB5fVRqdj1YCR+FbBvPlRThAAt2+bOFNw0RQ/CQk8tEH8
         0TwWUY6mGJO9yN4zea1zvrYWGMfoUeoOyy7qKxaRy8v83Bzvyrh1JqOZtbAyZ6lQfDIx
         Zc6Zm6tuprfQtvET0yeo3IhEOpe2Rt6DnK6GV4fNPkFk6jhVyXgMd1lEv5FPtD9PCLvf
         YPES4dJshcAw8X3YQLGbFbdWv8DWq8P6u6psr/TqVtzGoJ7tJhuZGeGdOQLLYJPBHKpJ
         lVMQ==
X-Forwarded-Encrypted: i=1; AL+hErHoVu2q1xhBAluyvCUFL215Niw+qj5F7zA8Bc2vb5xoVY5dl0SZUCgP0ESwy3kqalOLmC6uOZ2QmZao+eo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+lMXFOyizeOw7ucpT4mSqsfi7lRLcU784lf9Tf7zSmFeNiH38
	7jsuAA6Hm0u2P1plYY15Wj1LC041d0e9s0s6AEmjGaYvVvD9o1m1SnhP
X-Gm-Gg: AZFdTZfO8GWhhY5+U3SihpRv4MrpfEGapkR3lsTIP4aiKofyRcjiYjwFP+J09riczb9
	7xBxEuRfrc3H2Pji0lqHnaR0KgO2r9MFARdzpPeCtsjX9rz86Aj1tZPUy9XuI9RZut/gAAf1gYB
	26M1ptGjK1OsLsAZgiNgrXmpjt1FBIeOGJY+7xYAc301uqmbqgongugn/pRdV3JOxz7Vc++7XJt
	izpTxwCQWGvX1DznhzdDcW+AjsmUnEz480FSy720qS+MdbIWhse8TzS8oHJoPNBCFwkbF5c6yQe
	hYXG0ET7ygs93ofxBpx4XgEqw00EMyEDFh1MDrLuA+2hlKk25cvKXvRB2ARjyMQQOE4XFyu1S2s
	LneBpJnGlOiV1w3yE9I45v8pe6/gU8mYm76IfjkLTWzvCzLYwS0WvhciJDNZDYuChs+5jteqPQT
	fjK+DCiK7+St2nZSL+vkGWzxiqOShs8oOX/uNh005o/UjGR2aqdk4yr+Y3jULY1UOhh/hkVFx9r
	5qB/QZny0kD5AWDzoNwYeV/Ujm2UDOkCp9aOeirdN52mjYEDAqh7X/6qpiQcEGSopdlS9Vwseek
	5knOs/FxMmVTNIRHbpgBbapXsQXIa1eH23Vkm/q3
X-Received: by 2002:a2e:bd0f:0:b0:3aa:fa3e:21bd with SMTP id 38308e7fff4ca-3b00442fa1amr13454621fa.12.1796489847235;
        Sat, 05 Dec 2026 08:57:27 -0800 (PST)
Received: from home.paul.comp (paulfertser.info. [2001:470:26:54b:226:9eff:fe70:80c2])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcc4sm20274221fa.13.2026.12.05.08.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:57:24 -0800 (PST)
Received: from home.paul.comp (home.paul.comp [IPv6:0:0:0:0:0:0:0:1])
	by home.paul.comp (8.15.2/8.15.2/Debian-22+deb11u3) with ESMTP id 6B5GvKd5015919;
	Sat, 5 Dec 2026 19:57:21 +0300
Received: (from paul@localhost)
	by home.paul.comp (8.15.2/8.15.2/Submit) id 6B5GvIG3015918;
	Sat, 5 Dec 2026 19:57:18 +0300
Date: Sat, 5 Dec 2026 19:57:17 +0300
From: Paul Fertser <fercerpav@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Eric Biggers <ebiggers@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
        linux-geode@lists.infradead.org, Florian Bezdeka <florian@bezdeka.de>,
        Gert Robben <t2@gert.gr>, x86@kernel.org
Subject: Re: [PATCH] crypto: geode-aes - Remove driver
Message-ID: <axRCbV/dQcIYPDbi@home.paul.comp>
References: <20261204052433.2864924-1-ebiggers@kernel.org>
 <0d0a9545-980f-4feb-925c-1c0ab9b675c6@app.fastmail.com>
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
In-Reply-To: <0d0a9545-980f-4feb-925c-1c0ab9b675c6@app.fastmail.com>

Hi everybody,

On Fri, Dec 04, 2026 at 09:46:26AM +0100, Arnd Bergmann wrote:
> On Fri, Dec 4, 2026, at 06:24, Eric Biggers wrote:
> 
> > In summary: given the lack of evidence of any current users, the
> > orphaned and discontinued status of the platform itself, the remaining
> > bugs, and the presence of well-tested generic implementations of the
> > same algorithms, this driver isn't worth keeping.  Remove it.
...
> 
> - OpenWRT does support a geode image with the crypto module enabled.
>   I found two reference to using this for disk encryption, both for
>   the PC engines Alix board:
>   https://openwrt.org/toh/pcengines/alix?rev=1520110574
>   https://www.twam.info/hardware/alix/using-geodes-aes-engine-on-alix3d3
>   Apparently this is usable with the crypto driver but not using
>   the very slow CPU for software AES.
>   The Alix hardware platform was actively marketed from 2007 to 2017
>   when it became "Not recommended for new designs" and "EOL" in 2021.
> 
> Paul Fertser enabled the crypto module in OpenWRT in 2022, adding
> him to Cc in case he has more information on who might still be
> using this.

Alas I can't tell much more, I added it on request from an IRC user,
and the last time he joined the channel was on 21 Aug 2022, and that
was an an issue back from 2020[0]. I highly doubt he's still using
that Alix board.

My subjective impression is that dropping individual platform driver
can be critical for system performance for certain usecases and that
essentially violates the "we do not break userspace" rule. When
someone tries to remove the whole platform that will bring more
attention from the real users if any left and then you will see what's
actually still needed I guess.

[0] https://github.com/openwrt/openwrt/issues/7794

-- 
Be free, use free (http://www.gnu.org/philosophy/free-sw.html) software!
mailto:fercerpav@gmail.com
