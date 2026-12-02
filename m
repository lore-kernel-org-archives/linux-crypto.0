Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216975;
	b=luaODS348v+c47T7YJ19z10P3TUuZ7ioXh0aoatLkyvA0YhRDiy+v7WNMw+YqUeStd4k
	 NrH+DPnGw/fNXhVdpzyB9GKgxUpS9oe2H0GJmui8Qi91gxfDKcwzghAOaL3Y2pdcsHYGY
	 nTbe9RSOVMF51tS//1JbKnr/SxJ8SO/ib/nUe/mxKgNGU51MQwKaFC7mFKWRgxFDXuvod
	 xwp1jcUPOfvNsBckj8vDpsE5GodOxN9RPNBLqD5gYjd+uJsI199IGR0YaUgKBAHv/glma
	 lWp17tOZ+FT7t7BoooRZR4FEaHaBjejCRqygrO9EpWT1fRHnv85+KL/CEBcM3fBVIDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=D3SvUhzXKxJMzPUAKLyUUo+wC51mJdqTNO1MdHkGdYw=;
	b=NtnsR5lJEGZ6LSXvs6moRTPQB0E6YDvjBjt2JpiuB8e8zmp82DxwiLPZovtvHwF49/hD
	 nlggQcPojTmMTcnfVEXLqz04Kv+zeHlFmZgZavv9GCwK8/GURs+VrbaBBQGVoAxbv2xth
	 vBoTc+11n/lOEHo5yNAdXfLyZeAwNeNFUMuP5SviaTXRzC4gC23AAkuk9W1/6+eZNwH6h
	 U60uYQDOGOg7FQA92XnXHqmZXvGhHft0766AtDvs3h6VmKwRzft+h57/ETYPmI+jyPQv7
	 YuR/lPNAsN1aT1gomv28ZcBrWmtUzEkjaND1vkXPp8BBbxhVKdtQXk4gwtCMdEhoFcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="A3U0QzK/";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEB9606A31A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 13:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=A3U0QzK/
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so11051437f8f.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 05:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796216973; x=1796821773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D3SvUhzXKxJMzPUAKLyUUo+wC51mJdqTNO1MdHkGdYw=;
        b=A3U0QzK/H56mfp2Lqu6LyXShyu0prstVYC7MBFYnw2tqNC2IJ7gSqboja5Jbx2jK/T
         KzKH/stnfqqJmI9QacwYpjYSYoDkuoJvlbiXxlARfCmqkSy2ACr5vAWO9zK4LXYr7lm/
         qyJAa/vO+PRqxrlEM4TxXx0bxKAo3gyVJTfBOiZAZW/6rIR1JkBAKzOtGL15hdOCiGaV
         mf19B5DAmgNHfUA/YNR/U3cBs7djRqsef1E/5u7KEm/k+fsF3qBVHWLC5pV4cPtULHxa
         pGNgKE1SU5SUySdqF4LqIiiYLnOP61GcjpSJ9dWGZ5rmbdEVtMqItDKx7N7CCk4Osp85
         XQeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216973; x=1796821773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D3SvUhzXKxJMzPUAKLyUUo+wC51mJdqTNO1MdHkGdYw=;
        b=dRsOTUqnng49bt93WcBPsTfDSPlzp0yrU97i+8SR6vmUlYU3tv/GWxRtKxhKtWLk2q
         ABwp34/srv//6Cnn1ycxUbKpqwhSmPg6smYXPpFzARWmG6q8AyVVslCQqCSSVN46irNT
         nxQ3Df5GiiYavP3liNAXtgcp4utYyQMRi2wYsS2GGhnX3VUQHev8vgK0fUoxdwkx+Vzb
         7jZgkts1HR5heK6Vq0A0v6aePhccQFgj9HF5URFZkEQWre6TakiwaFef2IbdfiB6Fsvn
         UwVPnrQcRBE80zosDQKuxi9FpfnYnzPsf8/x3fLzvdV+lcwEafcwet/ETixb3yVuBZvD
         uesw==
X-Forwarded-Encrypted: i=1; AL+hErHnyIf7txlifV1O6pZxUNsg7CGbN4jNtHEWv1siV2PAtm/7sBoXgw8INykrbNL17dotEod7VHqfc9D9mLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+MyV20uOWUsk/fMatoNkSsgCKOtZ8cIi5O4nilsxzNJuRRdeS
	ZZyL5jZroPlr0r1KRlYNyxfxdTjuY3/Ef5DUrp6MFb61jzowOqTq6XQVKt6ruGUvvOs=
X-Gm-Gg: AZFdTZc86zO5BqC/y9Xz3BBi5KiBOuhQ53kr1iWstFm0ZmCccRqSFkfWNAwym7P/EKp
	B0hf+L8X7xNihPEarbpAUeA68WgfUEMbDBd5zBeTqoXNoKidYWk0r4bCLDjCGALLLSR4CurZN9b
	JS6H/xCCtiaa0CHEYd+PzWHuUEv3s98UcAOD4QxZpl1/pfZXD9GahWHHZt5UK8L9osFjzK7h4dD
	SDz8/AwuN+eutaEQCCkhI5LSMGAOgG759aeG+8MG63RLNVBJgEmv46OLR2rhgm4syKil71ksBLG
	K0hnZxEkY0ZEnRRGXmNCrzwxd/AjTcDna2FLKPow3IFI1EFoOxl95uRBjjK5O8x9IxIH7VgOlqU
	ptO93LdjQtKX8u22i673uRSVP/GwB7cOymr20T5rlTQBUey+jGSt9sE+ah+hH6Mf9lD6iwyHlkw
	xlbiP+FWMxFhMP3VLiDfu59b/NMSzcWxGVhcY2yvFrkJZfLzUnlSCWu9RkTh6QkbonCvVAXG0jJ
	NMuMl5sKw7f2ee6z6tnPedlbMS+qr4i+qDdYS7KzTWQUXPIt6JvUkhpZ+sgu8TVPjiHo+8EGwaa
	BPJZy7TxsamY4A6mrcU=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id ffacd0b85a97d-4bcae6f3c91mr35558901f8f.13.1796216972618;
        Wed, 02 Dec 2026 05:09:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm74423550f8f.6.2026.12.02.05.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:09:32 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 16:09:23 +0300
Subject: [PATCH] pkcs7: Reject signed attributes with an indefinite length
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
Message-Id: <20261202-signed_attr-v1-1-f66cc2a3ea6b@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02M0QrCMAxFf2Xk2cLW0Y75KyKSdnHLHqoknQhj/
 26rL74ETu69ZwclYVI4NzsIvVj5kQp0pwbigmkmw1NhsK31XTlGeU403TBnMY5cb0c/eHQ9lMV
 T6M7vr+1y/bFuYaWYq6I2AiqZIJjiUl//shrBcXwAz8Izv5IAAAA=
X-Change-ID: 20261202-signed_attr-5e5329676a53
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

RFC 5652 section 5.3 requires the signed attributes to be DER encoded,
so refuse signed attributes with an indefinite length instead of
digesting them.

Indefinite length attributes always fail in practice anyway since the
length of the attributes is included in the signed bytes.  Also the
kernel truncates away the 00 00 end-of-contents octets.

This patch is about correctness.  It doesn't affect real life.

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 crypto/asymmetric_keys/pkcs7_parser.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..cafb4541e2ae 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -633,6 +633,12 @@ int pkcs7_sig_note_set_of_authattrs(void *context, size_t hdrlen,
 		return -EBADMSG;
 	}
 
+	/* Signed attributes must be DER [RFC5652 5.3]: no indefinite length */
+	if (*((const u8 *)value - hdrlen + 1) == 0x80) {
+		pr_warn("Indefinite-length AuthAttrs not permitted\n");
+		return -EBADMSG;
+	}
+
 	/* We need to switch the 'CONT 0' to a 'SET OF' when we digest */
 	sinfo->authattrs = value - hdrlen;
 	sinfo->authattrs_len = vlen + hdrlen;

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261202-signed_attr-5e5329676a53

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

