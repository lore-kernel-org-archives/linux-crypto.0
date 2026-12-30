Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636922;
	b=x2fwAQB3yeVJwwo6ygX3c9fNpS4DFlP3TJtnr1JbTdC1T5SuhHOsTsJQ9Z/5EQIcsbIC
	 yW/r70wQbkB5FTugFf2k+fq8tER8fqrWSCbDlYKnTiwqUaIpe9+35O/+7+p/14lQpA9JC
	 7ncRXLV3qykWcr/2LY+BmDKhiC/Qz5KJpz9tfQb95ubEPV2GGEq1PFBRwnDMjRuODJroK
	 nAFjxUQC425IOB84Z7y3LgQ4c2VVU1/+tPTDv68fRCHtw5m5SOouIC7CAimqs71bDkJm8
	 DTFQaaqQY4YDIvMyBtYkR11sVWzt3MHNqVXuqbt+tpTlo6efkS4iYDsnlfwHQQcOTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
	b=HtHcjkLl7Pg6++/ElGAd+NQFVGXqcthApqoTH2aQmZNG/GDZf9oOy2WMSal8UbWWlKC/
	 +P/nHAPjrbgG1Z2HHOBjR959N4jR0bhBRTlWcfU+gguXo2cj5rrZQXeLZSWxqJN2OL/j7
	 xrIO10FcS8PhDxizxhAyrnIfiRbUlCCvkOw3/Asi9tKibsjrwtA9S3mxuRNksH+j9luPR
	 qIyC8sBRD9AdoZlhGJiDewyGgbslzzNHodCOBMX8DMYMD5J65JBN2NJOngRjTNrrXbQ6k
	 2IuGEOARkQZn0uvJSbzoxtuNVL2D30bc3Hgd+yz1l3itDofH+XwFxHnKnk7MBD+WaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8ywN2hW;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A843A606A335
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 13:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A843A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8ywN2hW
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12987907eec.0
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 05:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636921; x=1799241721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
        b=I8ywN2hWXlA8jXh8NcRrMylURPhuwQedT8/eLvzfvQAFICS9YrMbD0rRK5RQz+Tk9m
         nYP+nKDt9/kZRjEojWM5Nde+wPVV5HwkVgl7fy9ieLEidIoPnlONXaAlgW5CTRQa2W20
         iTJrLOIMUjwr3sfMBKYlnK/dP5G/pd2x+xZyThVJpah8msUdSDFkvgpchNL3PlpyodhU
         37pwV8vePpCJtFU/l3auGdugGxqpSG9vQ4ypcGQaCZkoFy/2yeOYrEd3iYhkq/WJH8kR
         uiADKTfyRxOpsIzsc/fy2bWNLxk695kq/F4hiKx1kh1nzpvo2aMZJkIm8jdDsHacnD3g
         dUZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636921; x=1799241721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
        b=FyWmRp6HbqlJG4w15VPq52knskKI+3BvBfwQatti8cxCyguLVs1Ng2V38ff11NPCxm
         TPS0aaV0DQIosjuuetyOvrMORXtwOuBPScAuWMqi4fiJMDOpBr/qXsjzHW6KNlPDV+U5
         cp5H+xQoNLfnppsv+4uC+jiaWyzFSRSSnJuIPGNYoeHTq1fzP9UICK6/XrWZ7zzWJ3FD
         PE7otaNa/Nb+I18b8z7jjLtmAfwmRAheQbpw+kbrtd68AKZKjn70IPHKh5daEY8rnVur
         pBUXMV1qLYqtWNRyqi9cUG/3E0LxVD+d5RHADlD2omaQtePD3Xoob8mb0IhrE+Vz5JSP
         Z7uw==
X-Forwarded-Encrypted: i=1; AL+hErGU90NObxFZCGyjm9oyevwg6bUu7SwyecPMBhjeGvro3cRW9HAuTn4YYpty8AWnG/RSo3b9ZkwiToYAo4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhnuuFUe3oOJFvuBNpF3ZOzZEvYcufqEFbeH+vvMgSSDH6rkk9
	fXVjkAQx+xVIlt/cNJ+d+jkSsAY2AYSvKXFW0R9GG2ZGYI1aEDQa+Yo0
X-Gm-Gg: AZFdTZcUyZEvXSFYCipOeSWPw7VoumkNB/ticTKkX8uOr6004FTjrgjSayZj+Aqnu3O
	E6vQYnaaPtTX46q4vFoDg8o06MksDRtjDF9IptH7gbIsFvfYqvHozmfi7wYf9G/Xcgpw8JZ66x1
	Nj3fnfza9Lh8hl7RegSlWH5QmVWSi13rzsu4kinBvwIA/0rdrwYsgwBww2zK4UsV3GtmYw+Afjh
	dxTcLIXW7m5RddCqU45nGzJC30p8Hr3hy8fQhiWPQlukWw6R2exdf9x2Su5KpgkbV6IhfkSROdQ
	FoSl00fW2djad4naAgTVHICDXzqXialgJG9o8UuuE4zLniyaFmBMegpl9IfLc1FMq1trKbvVT8R
	T0cEaKel9OCF/Zl2cj4Pej/uyYoIOHQQWd1r5dohMD9mq7Emj6RogxT0s2sZzMAY9LD2VSoiOd0
	alUnNAxD1y0gNKmXl4RP8P3TB0cGMEAVmIMYWyx8396V9+V/8cRrlEihFv7kZ8W46+6ioX0uOCw
	jck0XrBrSaeQnhCqWj72Kjc3lQBtHfBb7QOOvPfBxYC4qz0UEHVBb5TlaGpqKW6YGRnBE0OO4hQ
	CH+U3Z6KSyPFABtXtyomdJGCc5kw6yzJ/i63VsqiWywRFGhMAqUofMB1fMVp5a9r47aI0yB42Dj
	5visu0tqQlAfSYi4Ode/ngm5ROQ0r5pB8Xnh0xFz17wgBdH/4SXrnqY45sh2PwApq64xcBc7oBB
	7O3N1iQN2emC5LVQ/LHUk=
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr35452155eec.2.1798636920530;
        Wed, 30 Dec 2026 05:22:00 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm52963279eec.9.2026.12.30.05.21.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 05:22:00 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
Date: Wed, 30 Dec 2026 10:21:55 -0300
Message-ID: <20261230132156.14823-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
References: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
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

On Sun, Dec 27, 2026, Ignat Korchagin wrote:
> Instead of this description it would be better to include the bash
> script with exact commands directly in the commit message or even
> better - add a kernel selftest.

I wrote a KUnit test for pkcs7_get_digest() with three detached messages
generated by OpenSSL 4.1 and ran it on v7.4 (arm64, QEMU):

                                       without     with this patch
  ML-DSA-44, with authenticatedAttrs   len == 107  sha256 of the content
  ML-DSA-44, -noattr                   -EINVAL     -EINVAL
  ECDSA P-256, -noattr                 sha256 of the content in both

So for this patch:

Tested-by: Gabriel Rondon <grondon@gmail.com>

I have not tested patch 2.

Ryan, if you are not already writing a test, I can post mine on top of
this, or you can take it into your next version.

Gabriel
