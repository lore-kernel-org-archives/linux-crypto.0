Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373481;
	b=aASPx9ntO1ABrRz+hyiaNmjVyc3/WxASZXKsTnE5JBzRQTnPsel+GhAhvJUEbmv6LX5g
	 PG5nrWBkmN4VSiS+oXJrzx6eWi3tkvJWlDxah7TE1HK+l8iWENI+ALC6bEAESxdk5R1yW
	 UrUOV98MAnv2dPJx8s5Fdm39fICEjlrrNYZ1tw3XBvPc0coMssb2A4XUFKguFg/mfwONw
	 f/HZJs5qCrm6EnbzHBLv9/2oqi/OwbGjGlUndg5eEu4tOEJ4vfgqzt6afVf9v8bZYCa9F
	 8Wo5BSvMs2ZpJrFwc8WV2oKor0W4xyYOOW3O3UAtekFo8DIzlhJltcmQvI1U5V+SUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
	b=GLHytteee33wIyI0n2AjkyBFtTK+B9UriDRGuzeZWrw66qW2grCDs6QtnZhOY1Y6xsHk
	 V+tzpE0/F5KN1tmluLhRB8+J+ncENXV5/3NowXibPHCKPgG50a3rCQkEoBS52ht9bfXnb
	 ft8qm6JsXNDslqlTnP1Va5Mz1cUMI+Z+yYPEaH2pJxeMMXptdOtLydlyfwRoHzxq44uhO
	 G/xcaa8Tt+SDZCjwjT1IZ839RmyRTISfMDFmar8C8WoaXP33s75KOPnHMZq/cUTjba5F/
	 4XQHnptS8fE96Eb5UW/hP0m6LHTMEQ3N/D9psiY53s2yhtxWBiHgEDcTIGu26kMVcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CnGZwSgo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0A2606A69C
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0A2606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=CnGZwSgo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb606491faso1930105e9.3
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 00:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373472; x=1796978272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=CnGZwSgoAT/K+/X3OeGGuGRXTJNtvtw0USQa1LydEm6v4JoIgBLJGYz7hQbmlB+LX9
         RIU8WAtwzR67WjHBwm2hgk5309ie3vm1kcg/1q4FswKwWipa94bStZpb48sVtntvF1mI
         qFrkmaX99SLUDqlFeEvY4KSUswQkWsLtfkonGHl2A0Gw2ajqiUyDvLM0lxNfjTGakiJ6
         cIyDgxs3scGKfnKZCICB/rnogKFvd3zRLl+y373uNhMZoDUuwWYERdJ7eXwYWrPfgTzY
         5CoZ2swRzgPBnOyoYXjGIOmd91BI+c2Ey2TJrZTWbb2os63Hil3ngcB7+n2Iv8Ig4Xxl
         2rpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373472; x=1796978272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gw3j3yLjvPXmSgSfC7yngw35RuO5SUvNYmT6BbpS8+0=;
        b=yDFsmDXaMUQZJ4u5f+HehWTminVRibb960qY1hXc4WSrxmy+UarWxQ3h1WItxgJBhH
         WmBb8EVxDWHQ6V+eSZSzVMrWn28Lg3H5W3HiIqFTOF/xfehV0dl7smIt+CsCllS6wahg
         3vVtw+F1thrQWmCRe6NmG4CGbw+NFRJvdyOXh9Ifiv4MigwuOMpN9ZkCkai4ILkgqr7d
         E5njSfUvaQO228lRpX3OVsq0gyLf0LkLWO84T3H6h+3EHWuVLD5toKqv2JnRN2eNyqTu
         3THTdJa5Sb11P93Lrqj97QyHBDH51Ox/20fzjhpgmUzX5esYSWPvN9+5M0vNU+I3HJCg
         n7dg==
X-Forwarded-Encrypted: i=1; AL+hErFnITnvP8cT6UQJ1AtlF8sU0ftDHebBFKRKd71k0Gxvh6lSiK6b8fY3X1zaspfQZNlib4x7fVOj5EBIZaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RRr/MMQR1rcnrzc+1TXEj46DcdmqT72332ZsnH3M0nQpN9rHQ
	lqwGTfwGnDrx/dbMefPSs52TAQ7q7RcWGuk3L9nwHmiZnQLw5f0pKLMeDUvgoaCbZJQ=
X-Gm-Gg: AZFdTZeZR/jd8IR4YEaVnqZvWGNP0yfLhSfdQtFouF3xjRBdOTdNb5ELAUE4bemyoDs
	EEUG0D+5gM0WRlbVSW2gwn+37ZpfRGLCitfwWyrQNK8LZ/Eiikjh4j7tCjvIID33c9rBwZKXitr
	nipxdhYp7WFznjRNBsIPOjVsEhYd7muqKoQ3VD3vlIak3zXLh0ocWYAerLGTUeVQTdh27WhgWoK
	/iiRvwHr1PfZ0DQCBfWYTkvMmWjlOpGMumpsXKwPTqZ9noesOsOZOl1rVsow2SNqcffoFhDNle7
	w87mBaysJgbIaiFXc1OSIjVl6T2CN9Hi090zYAITI+fpIqT16WnHYmW0He50UVWWmFBwxdIGbbA
	ACKJ7qsBcovQapAnstqmEcUBB9ghPj1HFEmtemHwE8sZd9IFhhIqBmyCXTcU1bq0KZXS8FWekuL
	s1yDY6FpN+Izu5EX1qpVYqjP0ZD5ofHCfm4ZFUC7MEnF0Ne+s/ydEckymtgCKKN4M7BcM8m7XnI
	su+ZJ1gfKhXbeqy8I036bMUIJx6LV+Hxu/G5t3B6pmEauiY3xGYqXWtQGDVV+Cxs/sk0dxHUqi+
	DVMcJoAiG4aTd+DUL6gU
X-Received: by 2002:a05:600c:628b:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bbeb8d6bbemr21957135e9.22.1796373472031;
        Fri, 04 Dec 2026 00:37:52 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm39835845e9.2.2026.12.04.00.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:51 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:37:38 +0300
Subject: [PATCH 2/4] crypto: ccm - Fix off-by-one in set_msg_len()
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
Message-Id: <20261204-crypto_trivial-v1-2-9e0865f6d9ff@pereq.eu>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
In-Reply-To: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

RFC 3610 specifies the message length in section 2.1. (Inputs) as:

   3.  The message m, consisting of a string of l(m) octets where 0 <=
       l(m) < 2^(8L).  The length restriction ensures that l(m) can be
       encoded in a field of L octets.

So this limit check should be >= instead of >.

Nothing is really affected by this except everyone will refuse to
decrypt your data.  Also you have to be a privileged user to hit this
bug.

Fixes: 4a49b499dfa0 ("[CRYPTO] ccm: Added CCM mode")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/ccm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/ccm.c b/crypto/ccm.c
index 916441e4f2b8..b7ed78b7a168 100644
--- a/crypto/ccm.c
+++ b/crypto/ccm.c
@@ -72,7 +72,7 @@ static int set_msg_len(u8 *block, unsigned int msglen, int csize)
 
 	if (csize >= 4)
 		csize = 4;
-	else if (msglen > (1 << (8 * csize)))
+	else if (msglen >= (1 << (8 * csize)))
 		return -EOVERFLOW;
 
 	data = cpu_to_be32(msglen);

-- 
2.53.0

