Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113365;
	b=DjOZJyaR8lPc5OJE1uTndm+wL4bBhxhdBsxkgknoxjW2PHinJBN6Ly2VqS0q8Eihyht9
	 F1s0XsJgDjY/3EuXsMBwa7lGmz1i4ix6HICbBgE9dImGhCyUzyT39NIH2EHha8apwuihz
	 DmGFH19/6lbOF/rOE9nYAUeIOBgwgXkyEbTh2inRYknnO4lpQ96KDBUMKGYB+HojlwLRe
	 PgRFhIon1gujGs3SD5NV3qEZu9B2aA90yZSEKZSq66VOwrY5ckCkRGzJRcAGO/Rjp0SSx
	 0U3Yuwpizk5P78CG3NQQt7W02tvgwmxgXoFKJ+qCu0avZV7dA0BhqLYt10BzsYW8xSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
	b=UJDyOeK2RoMIHULBdhCcngv5d9G/PD7ZanC98TUxvgv9lhJ/AEcHrKXehSLXwTslzzFx
	 qIlIIYYl/ktmwuSMyrntxcerypLUYw3LR/Q8pV1BrAPLFJtAatWo2VB2l+lpRWQ3A3vV3
	 E/A8a37doyjmbgj7YTLCzatglut70WJ94XOHC9l+nWcnzRO5Jk2xOFIPQWZLAKXJWX5PM
	 +Ulhz5b7tPERUSq5ckUz8/yJpty13akeZFzvOEJg6hq5bVI99RccCEabYYkxlYOe+zwMH
	 /nuKekTTxUo2bWiNW2hLSdurndwRtn9AoF5xjDieBdm5oCeChR3eka7com4PdYzr0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U7zHZy4M;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DE5606A32A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 08:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DE5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U7zHZy4M
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so104155875e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 00:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796113362; x=1796718162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
        b=U7zHZy4MiVl1B9iFn7/vH4tri5aXlK06WIXCO4CR26hZgo8DO9/qGD3hOThJOdaS1c
         P/+INTnp9z6oFK+RqZF/5gcrSgckuw4oCedf1K2upJnSVYTfOursTcGoOYvm2VrI7520
         jtYM/pwfG0FnZWL79AmCZmsgV0qDhiX9Q9oCB34QujVTaPqK01dyBmCnzK3RuSStTTcB
         ZLBWmOTeQyzVsp8FZ3c65rXSrC/SISEtKafewqvYiaUcLzdQItG7JswzDfPKSMnE9wue
         i0h8BcJw6GPik0izgyDQboFW+FODai2wHnXJc7rvz4iBhqYuLynVDcHz7NqvlfcPYo0a
         N5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113362; x=1796718162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7d3X5tW7Y4QFZ8Fl7oH222LRIYyec/L6gtLUCrE5Dsc=;
        b=cdihI11BvGB2l0XpZnX0xdrBPAWIUOO+YAf4eRHsFvBxdC8CKJRT+bDY6CoFWtAtwZ
         Wreb8m40TSKPtYovR+qFNPMD267LGu6isk5Gd6d08eZ+65b8ITf43jx1MSR5otGAMWaP
         32g3xIBqR4Hlo73fbK5cJMNA+xkQx5KcYfskPF6pTEmvMFP0xBObISSI9r9yffjau8AZ
         Bzg2n+ALwRlQHIXVKHIWM4tZfs5rQFkvbbZTRH/MqqCWkTJorI4xInOKMipjZg33HA+u
         Rj9Of28cqOD0bv8DJUSWlOQmJajsO704/Rp/51J3HArpuMZEJH+F8d1cOFchuKkY1Mki
         VUXw==
X-Forwarded-Encrypted: i=1; AL+hErGXxeoxlDaXss7Hf9jMFEiXo5jLAiovh2JSu8XHEK/LWXXnNLQaEJSqcbDaQRyK4rm2fJMtsAGq8Cdvv/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BxEFJjflzPD6iF5npV38YUi/rNPizqZMvvHgaevjtquWIzmqW
	Sdpy7tN/i6OPXoI7ujCFcid+UfleohzjEC+kIV6GJnOX2WEsReIyi9zh5pplL7ihPPc=
X-Gm-Gg: AZFdTZdLheoQ8uBh9Sx0t8zSQmigszp5BYQBDmppFnjY9eTPs1fMWM6nC3/i7l8sizE
	rSv5KUmvEcntXbcYA1LtXxXjQ9TM/33jOyM0y4xEH/H8DI65XOI1y6L80c70/2Mk3ACtHojcgog
	chFY7yO7bEeVlIdvxhDyF5Ree/pgB3c4cbxOqi9uxvB0EiauIUcUPyozBXrxRBhUcJJFNb32frl
	iiL9U8VI3PeVoi5NTD9ttrla1sAX+U2HTX5mSGi6gKa6o5R0oj/OUo7TtrxxxxGOHfiMd0dwZRm
	E9jQmDfbfIkLBoOlyTW1nznhkZkz6bYZH5hid5vyhVytrYBGowzwwtZVcG7QINWq6kiK5mzL12F
	IMPl/dhnBN5hhK9iNXtst1EsvaLNsOuwd/AjZLb4rUa2D0XHXfVxiwLcOX+UAbgSXVryd5cWgSg
	nqzscXZ8IRRBy47SNxpdU6efSQremuFV4FXBisDJC/9GlEAmeoQv4sTJ1aC6PgXZr0GFkltDUhJ
	R9cDDQqZHdZVUouNrX1tNFzl9cFmnW1m7H88kmflNz4OrWyVShp0yLVijca3FJ1GmkvtlptjDB9
	SUp69+3TwkBBez/qqao=
X-Received: by 2002:a05:600d:18:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbbe79011fmr156606535e9.12.1796113362443;
        Tue, 01 Dec 2026 00:22:42 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm602982385e9.3.2026.12.01.00.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:22:42 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Tue, 01 Dec 2026 11:22:28 +0300
Subject: [PATCH 2/5] certs: Fix error checking in
 is_key_on_revocation_list()
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-pkcs7-v1-2-ace9edcd1a53@pereq.eu>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
In-Reply-To: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Woodhouse <dwmw2@infradead.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
 Eric Snowberg <eric.snowberg@oracle.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The is_key_on_revocation_list() function is a bit unusual because it
always returns errors.  An -EKEYREJECTED error is bad, while -ENOKEY
means the key was not on the revocation list and that's the success
path.

It works by re-using the pkcs7_validate_trust() function to find the key
in the revoked list.  If the key is found that's bad.  If it's not that's
good.  The problem is that pkcs7_validate_trust() gives up early with
-EKEYREJECTED when it encounters an invalid signature.

We could write a different function that doesn't give up instead of
re-using pkcs7_validate_trust(), but in practice a key with a bad
signature should never succeed so just treat that as revoked and return
-EKEYREJECTED.  Or if we hit an -ENOMEM in a non-malicious situation
then we are already scuppered so rejecting the key is fine.

Fixes: 56c5812623f9 ("certs: Add EFI_CERT_X509_GUID support for dbx entries")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 certs/blacklist.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/certs/blacklist.c b/certs/blacklist.c
index fa561c12eabf..abadeeb5baa7 100644
--- a/certs/blacklist.c
+++ b/certs/blacklist.c
@@ -294,6 +294,8 @@ int is_key_on_revocation_list(struct pkcs7_message *pkcs7)
 
 	if (ret == 0)
 		return -EKEYREJECTED;
+	if (ret != -ENOKEY && ret != -ENOPKG)
+		return ret;
 
 	return -ENOKEY;
 }

-- 
2.53.0

