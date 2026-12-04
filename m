Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380272;
	b=KGk8RHFGsy3C2xPCggzqpnG8cxYQeh47bSuBi8AmiDZvMxUPvTbY4ArcJ5JvP+RBcTiW
	 tgXtFK1CahDSNkXR5cml1l7VtpmHtaxPAnQwt5BCuyostMBAABd1zwcG2QI/vJUN5SoRO
	 AnogsjtvQjJLo5bam5zlnFoQLexAxEgCsbxBfcnuFz+zcbAhs9O4rWpY3FlUngBwCL9Hu
	 evCCKzCVmIlC8bfnRxSlH1A+VbSj0c22tdpQg3blMgGACJjs1LvYQPFTQa8n4Mrp/WAFm
	 h0PTBDvIuopNUne7Pe78KLwkXdRLekaRRraMC1md+pRoBnCOZsvIkczDrkuJMtUVLtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v/7We0pCce+6shG7HZEM+vJPbpGJED6vonNt1RaeegM=;
	b=tRIfGjpoYT9X6HGdYlW+ziadLCjsKkoVc9PsFUE3ZcJmwz0PC2fpqAIn2Q6XI0/pnmyD
	 TOxMwU8ij7quw3zHsxSG5TrVwyYHgL4G3Rx6uf4lXRgn2OqEdUvJ7siQbpCymtrVA2XNx
	 TUIyM9fflb3B8mHnhpiRUjoUBPvpFzRfjuemF6r1hYV+g3cFQzal6T+OBuG7tkN6Uec8g
	 7YC9rwj8a5ZlUFIqjDyvKEwuxqR9KOfkA9VUiyjLVWsI9oCQ8owbLLs/+QA8ke3I7IY8H
	 gmB9dL1LkR84Y3PgCuYPQrUlE99Gjqm/FlrViMzfxhpYl/0twQvz8u7AgViB60Z5+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sUqnRfh2;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D947B606A322
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 10:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D947B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=sUqnRfh2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so56861c88.0
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 02:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380270; x=1796985070; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/7We0pCce+6shG7HZEM+vJPbpGJED6vonNt1RaeegM=;
        b=sUqnRfh20kmvjrnQch/hYM+ij007nJ5zpDi+8BPDxoM/nr6bFonvKCUTWiRken3KXL
         W2Z8Id8woxI0zmnZ2DQZmxHFLzt8+ZbRZd6vFsVRHxWQDKgcXQZdG9KYqRbeX8jcTffL
         kOPL3XnIEGpiYm8zp2ZkSSB1PbtF+7Z83bD1lXKs0eANxR2oK6zZHratIFFTuySn1YUg
         36hivWFrlVII8N+yebSjElVf+Ea2iSDiBVO4iXQyrgrCaK6r8zPCHH8MrN+C90dh070J
         UuaW+vtGkNqpV35e5aTEtdsKpuA64pkZq1DVOhpkCiYNCkRVG6Wyc0S2Trdvla2To2GM
         y7jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380270; x=1796985070;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v/7We0pCce+6shG7HZEM+vJPbpGJED6vonNt1RaeegM=;
        b=E0pcckE2qgesZmQRFgR7Gy79P92sVszA8i1rZ7EWnPeDnD/EtsljE2O8dCoWrHYu5r
         FKjd2xIlIsFtmPAkhNHEugsf1t4FKRZf7Ye0RPBiTPc7cFpU6UcvMBQ3/DZ1/jVuetsz
         8jqR7mtibluhVTSSsA87IxvTO5rsj4dS51apXJK0iYu0HBhH8kJ7q1WwUfHkUULAbLpX
         MbyRqEC/pwmeHw5H84yyNrOCXeZn8EolZPCB7VYQjKnb9H/yoea/Zen8V1ikDxyOPg2w
         M6scRvL9Mcl1gw/z713eL+bluSHGBS0fNSr3lpyzqm+BB9eTsLIiyWJZsIsDyGnlZgzd
         ue2Q==
X-Forwarded-Encrypted: i=1; AL+hErFhOehfznpGoJ0iDeoPb1+O/Uw8VqMkqNwZ5Lri20Rz3zg8Uqk7LZacZ+boUojaFUz0lAXls9vmYbSJ7Jk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rXUWGvcSuMS2a+t2DuyRB5gPlse9GJnbloyA3BIyMvE0Q5/zC
	FNXG4NIUy6lM0NZSM4iYArjaRTArh4/TdDhOAn2gw1aOb60p8V8Rm0HJPkGPGf8Nbw==
X-Gm-Gg: AZFdTZf7n+SljZ7suUyFIHQgQxWGSy2cZ5a4GCL7dbBVRXa/c2zNMdRECUxO8TiZjYr
	FR84MAMdAY1orK5zxecURe7d9o/uo1jYnMHifA/MMMMxe/BrTGxP++6pap+cl/GRnt9W6ol+Iup
	8EF2LExM7Jbt6Ly9tYoXHyDSAetmXN5Pk5L9AEkY8OgG7jXZ6ZYbQkCg93XXpaLu6jDiZIC1TZD
	0xPO6i+S3SGOmv7zkrcSbM3LE0coOV1xpl2eKHgUZ84pIJfep4xpURif+JEPpX8hEJiV8GGvmEC
	qkhQfJU7zeJR5wa8vwxfTQ/r8384vhSXBZUttpb+x2BbYvH254XzUMLlZZ0N4PXmWcQzWqxSKVk
	cKa02ERITlTgLbtDg6L6rZwcqK7sEFq51Y43g25uJNguFQaBU0exE1dLH3hFlLqp3fYdnwT0bYs
	ODdIC6T+S3JBVsHwiAr+tRhpBkWx+aMpLkkUxZMyWL1C8syicWa2oAXPmMhBSYQHM2zsBECktE0
	3tmcHpVcUYNqdrKEM6bJ1JTJlrXyFydDqsFiqG4RvoJsgprSKUa+4xjP9qYfFeqoUuZcPt+EjOt
	mZGQRGjEZWF15uZvXuIoWWnwLUHbSOPHa6g++IMBsHguw/Tam5FnBU8n5VR4Wg==
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr1558638eec.14.1796380269656;
        Fri, 04 Dec 2026 02:31:09 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:09 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Subject: [PATCH v6 0/9] Add Greybus Sotfsvc and UART Node drivers
Date: Fri, 04 Dec 2026 16:00:45 +0530
Message-Id: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XOy2rDMBCF4VcRs/aUGcmSVa/yHqULXR1BsYPsm
 pbgdy8JpQ1U3Z7Fd/4rrKmWtMIorlDTXtayzDAK0wkIZzdPCUuEUYAkacgy4eTx3dUNt+rm9bL
 UDZ+l1tFoPYQ+QCfgUlMuH3fz5bUTcC7rttTP+8XOt/Vbky1tZySUVkbHvfODH04+uekt+cXV+
 LTUCW7mLh+doeVIJHSkvOess4/cdtSPw8Sq5SgktBzJWccu5H96+gdHcsvpkTAosiFZybHXbUf
 /OkzNHo2E2SYlTTTacP7rHMfxBerHrn/YAQAA
X-Change-ID: 20260810-gb-uart-transport-9255d6557c4c
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=10726;
 i=ayush@beagleboard.org; h=from:subject:message-id;
 bh=R22gxrcE13cQUQObeFKUTj6K/idYCIbpd8BvbsbeEzs=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZhP7Rl8QSTa0HmuLwfPZQBvHMFmnOD17yTh
 vSYtvoCGl2JAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dOu3EAC8l1AWl85T9DeNGOPJ9Es+G1sYRyUITmIO0bTEWXcl7F1pNFPMiA/rIG94k9ypkTm4adr
 p4zxPkoM7VY6b6ktkzCEI82qn1WXuDhLImnacjODIYFDjkjwFWJfUS8JQmEtje8f9AZQDALgXQZ
 2czMQpbRyPXEDiAZ2Wz1RzJUHV4FoT2zy49n61P78aVkC9HC+EVVYWyE/AF7cQoB/6F8tiTdq2O
 x5t95zQCde0Zyg6Zntpx7H7Gm6DpXMRni5CeLjXsKaN+B/2szD8TMeU5CYelbWLSS8puvpPPW42
 W9S5CNzimVQ2/hvVbZLId2iLfSpZDnDgFdNtQz+ibtp8jT6gmBBdBlm6OGMg40dYPCJVBAPvRI6
 H3/0SnsIHN7IM/WKKTuntijRKB57VV7PgmW6s5WZzl2wOJlAtDIaCHVMxdJrMoiX5au6q1pUTeK
 lPGPIQbUWOje7tU0BcO8JMw17GrVWJZ4JJ0yHjlTEgNYa1hoEbFh+bCVm7t2EUsM9bUyUM+7q/I
 D7DKmJLFzGx/bvWlfgnObMdNJuyTxRESKn05Bo0sU9lxDMbeIyaaWXxSOKnLpJ4fFzbq/0yybVX
 QKPxRRjWd8bk+Cw3OauYkrLTyisRUv48+4MqjJZoE83GoAPWTEiHZ84GCLUhxqZQyN2ANffza2j
 d01H3at0tOeGBzQ==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

A Greybus network needs an SVC (Supervisory Controller) to bring
interfaces up, assign device IDs and connect CPorts to the AP. On a
UniPro network the SVC is a real entity on the bus. On transports that
merely carry Greybus messages - a UART, an I2C bus, a network link -
nothing on the wire plays that role, so the SVC has to be emulated
somewhere: in a user-space bridge (gbridge), in coprocessor firmware
(cc1352p7 in gb-beagleplay), or open-coded inside the host driver itself.

This series moves the emulation into the kernel and makes it shared.
This was discussed in a prior RFC as well [2], but to keep things short,
removing the need for an external SVC greatly simplifies the greybus
network setup when nodes are directly connected over common transports
such as UART, I2C etc.

    gb-uart-node          gb-softsvc              greybus core
   (transport, serdev) <-> (SVC + host device) <-> (bundles, protocols)
        NodeOps            module_insert()
     submit_message()      module_remove()

gb-softsvc registers itself as a Greybus host device and answers the
SVC-side operations the core expects during interface bring-up and
teardown. A host driver implements the NodeOps trait to push data
towards its node, calls module_insert() to announce a new node,
submit_message() to hand incoming Greybus messages back to the core,
and module_remove() on disconnect.

The first user is gb-uart-node, a driver for Greybus nodes attached over
a plain serial port. Framing is HDLC, with a one-byte address (0x01 for
Greybus) and control byte, followed by the 16-bit CPort ID and the
Greybus message. No SVC firmware is required on the far end, so the node
can be a bare microcontroller speaking Greybus - a BeagleConnect Freedom
over its serial link, in this case. The testing is performed with
greybus-zephyr [0] implementation.

Both drivers are written in Rust, which is why the middle of the series
is abstractions rather than drivers. Only the APIs these two drivers
need are covered: protocols.rs abstracts the SVC-facing parts of
greybus_protocols.h, and types such as Greybus Interface do not
implement AlwaysRefCounted yet. The intent is to grow this as more Rust
host drivers appear rather than to abstract the whole subsystem up
front.

Patches 1 and 2 are small C-side preparations to the Greybus core:
exporting gb_connection_get()/gb_connection_put() and adding
gb_connection_hd_find_by_intf(), a lookup by remote interface and CPort
id for callers that only know the far end of a connection. Patch 3 adds
a CRC-CCITT abstraction, needed for HDLC frame checks. Patch 4 adds the
Greybus abstractions, patches 5 and 6 the two drivers, and patch 7 the
device tree binding for BeagleConnect Freedom.

Open questions
***************

- gb-uart-node imports types from gb-softsvc, so the series carries the
  Rust-to-Rust cross-module calling setup from nova-core [1]:
  gb_softsvc_exports.c plus the Makefile plumbing that emits crate
  metadata and generates the export list. This is a workaround for the
  build system not supporting Rust cross-module dependencies natively,
  and it should go away once that lands.

- Connection create/destroy and interface activate/resume in gb-softsvc
  currently just acknowledge the request. Callbacks into NodeOps can be
  added when a transport actually needs to act on them; I did not want
  to invent an interface without a user.

- Zerocopy is currently not being used in grebeybus/protocols.rs. They
  cannot be derived yet since types generated by bindgen do not have
  them, and it seems explicitly forbindden to manually impl the traits.
  So using old traits from transmute.

- The bindings are supposed to be created for actual device, but any MCU
  that supports Zephyr, can run the greybus-zephyr firmware with UART
  transport. So not sure if adding a beagle,beagleconnect-freedom
  compatible is the correct choice here.

- The individual patches can be spun off into independent patch series
  if required. The reason for this single patch series is to provide a
  complete picture of usage.

- Since gb-softsvc currently is not being used from a C driver, no C API
  is provided. However, if required, it can be added.

- Writing to UART from gb-uart-node is currently a bit broken. I am not
  quite sure what the safe way is to go from a non-bound device to a
  bound device. Any suggestions on this front are welcome.

- I am not sure if Rust abstractions should have a seperate entry in
  MAINTAINERS with me as the maintainer, or if they should just be added
  to the respective subsystem entries. As mentioned by Miguel Ojeda
  [3], this is upto greybus maintainers. So waiting on their inputs. I
  am available to be maintainer for the Rust abstractions for greybus
  if required.

[0]: https://github.com/beagleboard/greybus-zephyr
[1]: https://lore.kernel.org/all/20260622-nova-exports-v5-0-6191773fc977@nvidia.com/
[2]: https://lore.kernel.org/all/ecca8eb2-8e5a-4770-bcf6-3fb49773088b@beagleboard.org/
[3]: https://lore.kernel.org/all/CANiq72mA6pTmPJUk8g7y3Z=wetFMXdzHLiPEPChpY4OTg3OHiw@mail.gmail.com/

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
Changes in v6:
- Rework patch 1 from last series. Now updating the active count in a
  single lock.
- Fix sashiko-bot flagged problems.
- Handle case when responses to SVC arrive with a non-success code.
- Link to v5: https://lore.kernel.org/r/20261103-gb-uart-transport-v5-0-f8e326d6561f@beagleboard.org

Changes in v5:
- Remove AlwaysRefCounted impl from Interface. No longer required.
- Fix invalid comments.
- Fix interface drop in spinlock.
- Impl AlwaysRefCounted for hd::Device only in normal context.
- Match the bus device struct defination in device.rs docs.
- Return GB_OP_PROTOCOL_BAD instead of ENOTSUP when encountering an
  unknown message.
- Fix possible race condition in SVC module removed. Flagged by
  sashiko-bot. Involved, ensuring that operation_cancel cannot drop an
  in-flight message.
- Fix timer leak in a greybus operation.
- Check write_all return.
- Return E2BIG when frame lenght is exceeded in uart node driver.
- Link to v4: https://lore.kernel.org/r/20261021-gb-uart-transport-v4-0-c308ce821d45@beagleboard.org

Changes in v4:
- Remove gb_uard_node::GbUartNode::unbind. Suggested by Markus Probst,
  since write is still valid after unbind.
- Add inline attribute where suggested.
- Remove patch 1. No longer required with modifications to the old patch
  2.
- Increse hdlc max buffer size to 512 bytes.
- Send module_removed request before removing from map.
- Also do not hold lock across interface drop.
- Link to v3: https://lore.kernel.org/r/20261013-gb-uart-transport-v3-0-81d0a8a1acf7@beagleboard.org

Changes in v3:
- Fix incorrect email in MAINTAINERS.
- Make CONFIG_RUST_GREYBUS_ABSTRACTIONS depend on sysfs like
  CONFIG_GREYBUS.
- Fix cleanup in hd::Registration::new in case of errors.
- Fix comments.
- Fix Msg AsBytes impl as suggested by sashiko-bot.
- Use SpinLock for intf_map. This should be fine since we need locking
  only for getting the interface. We do not hold locks across operations.
- Properly drop message in case of buffer overflow in gb_uart_node.
- Link to v2: https://lore.kernel.org/r/20260827-gb-uart-transport-v2-0-a03bb1f5fbd1@beagleboard.org

Changes in v2:
- Fix possible null pointer dereference in
  gb_connection_hd_find_by_intf. Flagged by sashiko-bot.
- Remove prompt CONFIG_RUST_CRC_CCITT_ABSTRACTIONS Kconfig symbol.
- Add CONFIG_RUST_GREYBUS_ABSTRACTIONS to ensure that greybus is
  built-in for rust abstractions to work.
- Use gfp_mask in message_send callback.
- Only provide a Message reference in message_cancel callback.
- Add invariant comment for Registration.
- Call Registration->add directly in new, before constructing
  Registration.
- Add Send and Sync bounds to T in Registration<T>
- Set endo_id as 0. Is not used anywhere.
- Fix module_insert intf_count. Was hardcoded to 1 by mistake. Flagged by
  sashiko-bot.
- Check for empty intfs slice in Module::new.
- Remove module in serdev::Driver::unbind instead of on drop.
- Make gb_uart_node write atomic. Using temp buffer to build frame.
- Fix import style.
- Reorder beagleconnect-freedom dtbinding patch to be before gb_uart_node.
- Add vbat-supply and reg properties to beagleconnect-freedom dtbinding.
- Reference spi-peripheral-props in beagleconnect-freedom dtbinding.
- Link to v1: https://lore.kernel.org/r/20260820-gb-uart-transport-v1-0-282da14ab7b7@beagleboard.org

---
Ayush Singh (9):
      greybus: operation: keep request active across message_send
      greybus: operation: arm request timeout before sending
      greybus: svc: add gb_svc_flush()
      greybus: connection: Add greybus_data_rcvd_by_intf()
      rust: crc_ccitt: add CRC-CCITT abstraction
      rust: kernel: Add greybus abstractions
      drivers: greybus: Add software SVC implementation
      dt-bindings: beagle: Add BeagleConnect Freedom
      greybus: Add Rust UART node driver

 .../beagle/beagle,beagleconnect-freedom.yaml       |  62 +++
 MAINTAINERS                                        |  15 +
 drivers/greybus/.gitignore                         |   1 +
 drivers/greybus/Kconfig                            |  35 ++
 drivers/greybus/Makefile                           |  50 ++
 drivers/greybus/connection.c                       |  47 ++
 drivers/greybus/gb_softsvc.rs                      | 570 +++++++++++++++++++++
 drivers/greybus/gb_softsvc_exports.c               |  15 +
 drivers/greybus/gb_uart_node.rs                    | 270 ++++++++++
 drivers/greybus/operation.c                        |  74 ++-
 drivers/greybus/svc.c                              |  14 +
 include/linux/greybus/connection.h                 |   2 +
 include/linux/greybus/svc.h                        |   1 +
 lib/crc/Kconfig                                    |   7 +
 rust/bindings/bindings_helper.h                    |   2 +
 rust/kernel/alloc.rs                               |   6 +
 rust/kernel/crc_ccitt.rs                           |  26 +
 rust/kernel/greybus/hd.rs                          | 391 ++++++++++++++
 rust/kernel/greybus/mod.rs                         | 200 ++++++++
 rust/kernel/greybus/protocols.rs                   | 454 ++++++++++++++++
 rust/kernel/lib.rs                                 |   4 +
 21 files changed, 2224 insertions(+), 22 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260810-gb-uart-transport-9255d6557c4c

Best regards,
-- 
Ayush Singh <ayush@beagleboard.org>

